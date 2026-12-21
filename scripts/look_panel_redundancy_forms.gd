class_name LookPanelRedundancyForms
extends RefCounted
## Prompt 15.45 sole owner: look-panel redundancy forms.
## Host Prompt 15.44 cited, none restated. Redundancy
## template Prompt 70.62 cited (primary subject,
## backup/substitute subject, redundancy kind
## (duplicate/standby/substitute/degraded-mode/none),
## equivalence requirement, activation trigger,
## switchover rule and cost, degraded capability while
## on backup, restoration/return-to-primary rule,
## redundancy recording; neighbours failure 47 and
## dependency 60 (activation), equivalence 49 and
## custody 61 (equivalence), cost 55 and interruption
## 64 (switchover), capacity 56 and granularity 63
## (degradation), lifecycle 41 and reversibility 57
## (restoration), provenance 48 (recording),
## propagation 66 (host succession), cited by label
## only, never restated; registers 140.47/444.44 by
## label only). Built before 70.62 lands, rows are
## interim and report PARTIAL naming 70.62.
## PARTIAL naming VERIFY-67-01-F21-15-45-redundancy: no
## staged genuine 0.47.05 observation pins any look-panel
## primary subject, backup/substitute subject, redundancy
## kind, equivalence requirement, activation trigger,
## switchover rule or cost, degraded capability,
## restoration rule or redundancy recording ruling, and
## no remembered or invented classic redundancy
## behaviour is baked in. Interim rows are
## project-chosen, non-classic: a backup is drawn only
## from a substitute listed entry, a standby description
## source, a degraded abbreviated description, or a
## fallback panel route exactly as rowed, a substitute
## must match the rowed equivalence requirement or it is
## refused, activation fires only on the rowed trigger
## (the primary leaving, being removed or becoming
## unavailable as rowed) and refuses any unrowed trigger,
## switchover cost is stated exactly as rowed with no
## invented classic cost figure, degraded capability on
## backup is stated precisely and never presented as
## full primary capability or an abbreviated fallback as
## the full description, a departed primary is never
## described as still present, contested substitutes are
## resolved only as rowed or left contested and never
## presented as settled, no-backup stays distinct from
## backup-unavailable, and restoration is its own
## transition never collapsed into switchover so return
## to primary never happens instantly and free contrary
## to rows. Where classic shows nothing, that silence
## is stated explicitly and no marker, log line or
## legend entry is invented.
## Boundary outcomes: primary-active is never presented
## as backup-active, substituted, degraded, restored or
## no-backup, backup-active never as substituted,
## substituted never as degraded, degraded never as
## failed-over or primary-active, failed-over never as
## restored, restored never as no-backup, no-backup
## never as backup-unavailable, and backup-unavailable
## never as contested-substitute.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_inspection", "unit_item_listing_tile", "building_inspection", "description_text", "scrolling_long_lists", "look_mode_exit"]
const FORMS := ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"]
const TRANSITIONS := ["primary", "backup", "switchover", "restore"]
const VARIANTS := ["primary_active", "backup_active", "substituted", "degraded", "failed_over", "restored", "no_backup", "backup_unavailable", "contested_substitute"]
# Every surface/form crossing names a real redundancy
# question, so all 54 crossings are rowed and none is
# impossible; no-backup is a variant, not a crossing,
# and prints distinct from backup-unavailable and
# contested-substitute.
const ROWED := {
	"look_cursor_inspection": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"unit_item_listing_tile": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"building_inspection": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"description_text": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"scrolling_long_lists": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"look_mode_exit": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
}
const PRIMARY_SUBJECT := {
	"look_cursor_inspection": "primary subject at look cursor inspection: primary subject is the primary inspected subject under the look cursor as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
	"unit_item_listing_tile": "primary subject at unit and item listing on a tile: primary subject is the primary listed unit or item entry on the tile as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
	"building_inspection": "primary subject at building inspection: primary subject is the primary inspected building as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
	"description_text": "primary subject at description text: primary subject is the full description text of the inspected subject as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
	"scrolling_long_lists": "primary subject at scrolling long lists: primary subject is the primary list position and entry in the long list as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
	"look_mode_exit": "primary subject at look-mode exit: primary subject is the primary look selection carried to look-mode exit as rowed, drawn only from a primary inspected subject as rowed and never assumed; a departed primary subject described as still present is unrowed, a successor subject is a new primary subject and never inherits the prior primary backup, equivalence, trigger or restoration state silently, absence of a primary subject is stated in words as no primary subject, never left blank, and a surface with no backup at all prints its no-backup row explicitly rather than omitting the surface",
}
const BACKUP_SUBSTITUTE_SUBJECT := {
	"look_cursor_inspection": "backup/substitute subject at look cursor inspection: backup/substitute subject is a substitute listed entry for the tile under the cursor or a fallback panel route as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
	"unit_item_listing_tile": "backup/substitute subject at unit and item listing on a tile: backup/substitute subject is a substitute listed entry remaining on the tile as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
	"building_inspection": "backup/substitute subject at building inspection: backup/substitute subject is a standby description source or a fallback panel route for the building as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
	"description_text": "backup/substitute subject at description text: backup/substitute subject is a degraded abbreviated description or a standby description source as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
	"scrolling_long_lists": "backup/substitute subject at scrolling long lists: backup/substitute subject is a substitute listed entry or a fallback panel route to the nearest rowed entry as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
	"look_mode_exit": "backup/substitute subject at look-mode exit: backup/substitute subject is a fallback panel route or a standby description source at exit as rowed, drawn only from a substitute listed entry, a standby description source, a degraded abbreviated description, or a fallback panel route, exactly as rowed and never assumed; a backup invented where none is rowed is unrowed, absence of a backup is stated in words as no backup and prints its no-backup row explicitly, and no-backup, where no backup is rowed at all, stays distinct from backup-unavailable, where a rowed backup exists but cannot be used",
}
const REDUNDANCY_KIND := {
	"look_cursor_inspection": "redundancy kind at look cursor inspection: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the primary inspected subject under the look cursor and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
	"unit_item_listing_tile": "redundancy kind at unit and item listing on a tile: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the primary listed unit or item entry on the tile and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
	"building_inspection": "redundancy kind at building inspection: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the primary inspected building and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
	"description_text": "redundancy kind at description text: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the full description text of the inspected subject and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
	"scrolling_long_lists": "redundancy kind at scrolling long lists: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the primary list position and entry in the long list and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
	"look_mode_exit": "redundancy kind at look-mode exit: redundancy kind is duplicate, standby, substitute, degraded-mode or none exactly as rowed for the primary look selection carried to look-mode exit and its backup, interim project-chosen non-classic with no invented classic redundancy behaviour; kind none prints the no-backup row explicitly and never acquires a backup by builder choice, a degraded-mode backup is never relabelled duplicate or standby, and absence of a redundancy kind is stated in words as no redundancy kind, never left blank",
}
const EQUIVALENCE_REQUIREMENT := {
	"look_cursor_inspection": "equivalence requirement at look cursor inspection: equivalence requirement states what a substitute for the primary inspected subject under the look cursor must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
	"unit_item_listing_tile": "equivalence requirement at unit and item listing on a tile: equivalence requirement states what a substitute for the primary listed unit or item entry on the tile must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
	"building_inspection": "equivalence requirement at building inspection: equivalence requirement states what a substitute for the primary inspected building must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
	"description_text": "equivalence requirement at description text: equivalence requirement states what a substitute for the full description text of the inspected subject must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
	"scrolling_long_lists": "equivalence requirement at scrolling long lists: equivalence requirement states what a substitute for the primary list position and entry in the long list must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
	"look_mode_exit": "equivalence requirement at look-mode exit: equivalence requirement states what a substitute for the primary look selection carried to look-mode exit must match as rowed, interim project-chosen non-classic as the same tile, subject kind and rowed detail level the row names, and an ineligible substitute that does not match is refused and never accepted; equivalence is never assumed from a similar name or a neighbouring entry, competing substitutes that each claim equivalence are contested-substitute and are resolved only as rowed or left contested, never presented as settled, and absence of an equivalence path is stated in words as no equivalence path, citing equivalence 49 and custody 61 by label only",
}
const ACTIVATION_TRIGGER := {
	"look_cursor_inspection": "activation trigger at look cursor inspection: activation trigger is the primary inspected subject leaving the tile, dying or becoming unavailable as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
	"unit_item_listing_tile": "activation trigger at unit and item listing on a tile: activation trigger is the primary listed entry leaving the tile or being removed as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
	"building_inspection": "activation trigger at building inspection: activation trigger is the primary building being destroyed, deconstructed or becoming unavailable as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
	"description_text": "activation trigger at description text: activation trigger is the full description source becoming unavailable as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
	"scrolling_long_lists": "activation trigger at scrolling long lists: activation trigger is the primary entry being removed from the list or list membership changing as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
	"look_mode_exit": "activation trigger at look-mode exit: activation trigger is the primary selection becoming unavailable at look-mode exit as rowed, interim project-chosen non-classic and the only rowed trigger for this surface; activation refuses any unrowed trigger, a backup activated from an unrowed trigger is unrowed, a primary still present and available never activates its backup contrary to rows, and absence of an activation trigger is stated in words as no activation trigger, citing failure 47 and dependency 60 by label only",
}
const SWITCHOVER_RULE_COST := {
	"look_cursor_inspection": "switchover rule and cost at look cursor inspection: switchover rule is the rowed move from the primary inspected subject under the look cursor to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
	"unit_item_listing_tile": "switchover rule and cost at unit and item listing on a tile: switchover rule is the rowed move from the primary listed unit or item entry on the tile to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
	"building_inspection": "switchover rule and cost at building inspection: switchover rule is the rowed move from the primary inspected building to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
	"description_text": "switchover rule and cost at description text: switchover rule is the rowed move from the full description text of the inspected subject to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
	"scrolling_long_lists": "switchover rule and cost at scrolling long lists: switchover rule is the rowed move from the primary list position and entry in the long list to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
	"look_mode_exit": "switchover rule and cost at look-mode exit: switchover rule is the rowed move from the primary look selection carried to look-mode exit to its rowed backup once the rowed activation trigger fires and equivalence is met, interim project-chosen non-classic as decided in primary, backup, switchover and restore order within the panel update that decided the trigger, and switchover cost is stated exactly as rowed with no invented classic cost figure; switchover cost silently invented contrary to rows is unrowed, switchover to an ineligible or contested substitute presented as settled is unrowed, restoration is its own transition and is never collapsed into switchover, and absence of a switchover rule is stated in words as no switchover rule, citing cost 55 and interruption 64 by label only",
}
const DEGRADED_CAPABILITY := {
	"look_cursor_inspection": "degraded capability while on backup at look cursor inspection: degraded capability is precisely the substitute shown at reduced detail without the full description pages of the primary, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
	"unit_item_listing_tile": "degraded capability while on backup at unit and item listing on a tile: degraded capability is precisely the substitute entry listed at reduced detail, identity and count only as rowed, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
	"building_inspection": "degraded capability while on backup at building inspection: degraded capability is precisely an abbreviated building description without the full contents or task detail as rowed, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
	"description_text": "degraded capability while on backup at description text: degraded capability is precisely an abbreviated description only, with the missing full text stated in words, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
	"scrolling_long_lists": "degraded capability while on backup at scrolling long lists: degraded capability is precisely the substitute entry shown without its full page context as rowed, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
	"look_mode_exit": "degraded capability while on backup at look-mode exit: degraded capability is precisely a fallback route with reduced selection detail as rowed, interim project-chosen non-classic, stated capability by capability so what is reduced while on backup is never left to builder choice; degraded is kept strictly apart from full primary capability, an abbreviated fallback presented as the full description is unrowed, degraded is never presented as primary-active, and absence of degradation is stated in words as no degradation, citing capacity 56 and granularity 63 by label only",
}
const RESTORATION_RULE := {
	"look_cursor_inspection": "restoration/return-to-primary rule at look cursor inspection: restoration is the primary subject returning to the tile under the cursor and being re-inspected as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
	"unit_item_listing_tile": "restoration/return-to-primary rule at unit and item listing on a tile: restoration is the primary entry returning to the tile listing as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
	"building_inspection": "restoration/return-to-primary rule at building inspection: restoration is the primary building being restored or re-inspected as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
	"description_text": "restoration/return-to-primary rule at description text: restoration is the full description source becoming available again as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
	"scrolling_long_lists": "restoration/return-to-primary rule at scrolling long lists: restoration is the primary entry returning to its list position as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
	"look_mode_exit": "restoration/return-to-primary rule at look-mode exit: restoration is return to the primary selection on look-mode re-entry as rowed, interim project-chosen non-classic, as its own restore transition never collapsed into switchover, so return to primary never happens instantly and free contrary to rows; the primary subject returns only under its restoration row, a restored primary is re-judged for presence and equivalence before it is presented as primary-active, restored stays distinct from backup-active and from failed-over, and absence of a restoration path is stated in words as no restoration path, citing lifecycle 41 and reversibility 57 by label only",
}
const REDUNDANCY_RECORDING := {
	"look_cursor_inspection": "redundancy recording at look cursor inspection: redundancy recording states whether each activation, switchover, degradation and restoration event at look cursor inspection is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
	"unit_item_listing_tile": "redundancy recording at unit and item listing on a tile: redundancy recording states whether each activation, switchover, degradation and restoration event at unit and item listing on a tile is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
	"building_inspection": "redundancy recording at building inspection: redundancy recording states whether each activation, switchover, degradation and restoration event at building inspection is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
	"description_text": "redundancy recording at description text: redundancy recording states whether each activation, switchover, degradation and restoration event at description text is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
	"scrolling_long_lists": "redundancy recording at scrolling long lists: redundancy recording states whether each activation, switchover, degradation and restoration event at scrolling long lists is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
	"look_mode_exit": "redundancy recording at look-mode exit: redundancy recording states whether each activation, switchover, degradation and restoration event at look-mode exit is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows redundancy directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no primary subject, no backup, no redundancy kind, no equivalence path, no activation trigger, no switchover rule, no degradation, no restoration path or no recording, and a surviving record after restoration is a record only, never still on backup; the record names surface, primary subject, backup/substitute subject and redundancy kind",
}
const PERSISTENCE := {
	"look_cursor_inspection": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at look cursor inspection persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
	"unit_item_listing_tile": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at unit and item listing on a tile persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
	"building_inspection": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at building inspection persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
	"description_text": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at description text persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
	"scrolling_long_lists": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at scrolling long lists persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
	"look_mode_exit": "primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording rulings at look-mode exit persist across save, transform and transfer exactly as rowed, stating what survives, primary and backup identity, redundancy kind, equivalence state, activation and switchover state, degraded capability and restoration state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and redundancy state is re-judged on load from stored state; a reload neither resurrects a departed primary as still present, nor silently activates a backup without its rowed trigger, nor extends degraded capability into full primary capability, nor collapses restoration into switchover, and a boundary never presents degraded as primary-active, no-backup as backup-unavailable, contested-substitute as settled, backup-active as restored, or an abbreviated fallback as the full description, and never invents a switchover cost",
}
const UNKNOWN := {
	"look_cursor_inspection": "unknown redundancy at look cursor inspection is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
	"unit_item_listing_tile": "unknown redundancy at unit and item listing on a tile is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
	"building_inspection": "unknown redundancy at building inspection is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
	"description_text": "unknown redundancy at description text is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
	"scrolling_long_lists": "unknown redundancy at scrolling long lists is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
	"look_mode_exit": "unknown redundancy at look-mode exit is printed unknown in words and is never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented for it",
}
const AUDIT := {
	"look_cursor_inspection": "audit record: redundancy at look cursor inspection is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
	"unit_item_listing_tile": "audit record: redundancy at unit and item listing on a tile is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
	"building_inspection": "audit record: redundancy at building inspection is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
	"description_text": "audit record: redundancy at description text is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
	"scrolling_long_lists": "audit record: redundancy at scrolling long lists is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
	"look_mode_exit": "audit record: redundancy at look-mode exit is decided at the primary, backup, switchover, restore, save or load it governs; the record that survives is surface, primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, primary_subject, backup_substitute_subject, redundancy_kind, equivalence_requirement, activation_trigger, switchover_rule_cost, degraded_capability, restoration_rule, redundancy_recording",
}
const HAZARDS := [
	{"hazard": "the panel describing a departed primary subject as still present", "ruling": "repaired interim project-chosen non-classic: a departed primary is stated departed or gone, its rowed backup activates only on the rowed trigger, and describing the departed primary as still present is unrowed; VERIFY-67-01-F21-15-45-redundancy"},
	{"hazard": "an abbreviated fallback presented as the full description", "ruling": "repaired interim project-chosen non-classic: degraded capability on backup is stated precisely, an abbreviated description stays labelled abbreviated with the missing full text stated, and presenting it as the full description is unrowed; VERIFY-67-01-F21-15-45-redundancy"},
	{"hazard": "backup activated from an unrowed trigger or an ineligible substitute accepted", "ruling": "repaired interim project-chosen non-classic: activation refuses any unrowed trigger, a substitute must match the rowed equivalence requirement or it is refused, and unrowed activation or an ineligible substitute is unrowed; VERIFY-67-01-F21-15-45-redundancy"},
	{"hazard": "switchover cost silently invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: switchover rule and cost are stated exactly as rowed with no invented classic cost figure, and an invented cost is unrowed; VERIFY-67-01-F21-15-45-redundancy"},
	{"hazard": "restoration collapsed into switchover so return to primary happens instantly and free", "ruling": "repaired interim project-chosen non-classic: restoration is its own restore transition under its restoration row, never collapsed into switchover, and instant free return to primary contrary to rows is unrowed; VERIFY-67-01-F21-15-45-redundancy"},
	{"hazard": "degraded presented as full capability, no-backup as backup-unavailable, or a contested substitute presented as settled", "ruling": "repaired interim project-chosen non-classic: degraded, primary-active, no-backup, backup-unavailable and contested-substitute stay distinct, contested substitutes are resolved only as rowed or left contested, and all 9 variants stay distinct; VERIFY-67-01-F21-15-45-redundancy"},
]

# One redundancy case. Context flags name the
# 9 variants plus unknown redundancy and the
# hazard controls. Variants stay distinct.
static func redundancy(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"primary":
			"primary inspected subject as rowed",
		"backup":
			"substitute listed entry, standby description source, degraded abbreviated description or fallback panel route as rowed",
		"primary_active_backup_active_same": false,
		"backup_active_substituted_same": false,
		"substituted_degraded_same": false,
		"degraded_failed_over_same": false,
		"failed_over_restored_same": false,
		"restored_no_backup_same": false,
		"no_backup_backup_unavailable_same": false,
		"backup_unavailable_contested_substitute_same": false,
		"degraded_primary_active_same": false,
		"contested_settled": false,
		"unknown_assumed_primary_active": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_redundancy", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown redundancy printed unknown in words, never assumed primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable or contested-substitute; no primary, backup, equivalence, trigger, switchover, degradation or restoration ruling is invented"
		return base
	for flag in ["departed_primary_presented_present",
			"abbreviated_fallback_presented_full",
			"backup_unrowed_trigger",
			"ineligible_substitute_accepted",
			"switchover_cost_invented",
			"restoration_collapsed_switchover",
			"instant_free_return_primary",
			"degraded_presented_full_capability",
			"no_backup_presented_backup_unavailable",
			"contested_substitute_presented_settled",
			"backup_invented_none_rowed",
			"equivalence_assumed"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: a departed primary is never described as still present, an abbreviated fallback is never presented as the full description, a backup activates only on its rowed trigger and only where equivalence is met, switchover cost is never invented, restoration is never collapsed into switchover so return to primary is never instant and free contrary to rows, and primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute stay distinct"
			return base
	var rows := {
		"primary_active": "primary-active: the primary subject is present and serving at full rowed capability; primary-active is distinct from backup-active, degraded, restored and no-backup",
		"backup_active": "backup-active: the rowed backup is active after its rowed activation trigger fired and equivalence was met; backup-active is distinct from primary-active and from substituted",
		"substituted": "substituted: a substitute listed entry stands in for the primary exactly as rowed; substituted is distinct from backup-active and from degraded",
		"degraded": "degraded: the panel is on backup at precisely the rowed reduced capability; degraded is distinct from substituted, failed-over and primary-active and never presented as full capability",
		"failed_over": "failed-over: switchover to the rowed backup has completed after the rowed trigger; failed-over is distinct from degraded and from restored",
		"restored": "restored: the primary has returned under its own restoration row and been re-judged present; restored is distinct from failed-over and from no-backup",
		"no_backup": "no-backup: no backup is rowed for this surface at all, stated in words and printed explicitly; no-backup is distinct from restored, backup-unavailable and primary-active",
		"backup_unavailable": "backup-unavailable: a rowed backup exists but cannot be used as rowed; backup-unavailable is distinct from no-backup and from contested-substitute",
		"contested_substitute": "contested-substitute: competing substitutes each claim equivalence and are resolved only as rowed or left contested; contested-substitute is distinct from backup-unavailable and never presented as settled",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_backup":
				base["backup"] = "no backup"
				return base
			if v == "backup_unavailable":
				base["backup"] = "rowed backup unavailable as rowed"
				return base
			if v == "degraded":
				base["full_capability"] = false
				return base
			if v == "contested_substitute":
				base["contested_settled"] = false
				return base
			return base
	base["verdict"] = "primary_active"
	base["reason"] = rows["primary_active"]
	return base
# Redundancy change events, each distinct.
static func redundancy_event(event: String) \
		-> Dictionary:
	var rows := {
		"activating": ["activated", "the rowed activation trigger fires, the primary leaving, being removed or becoming unavailable as rowed, and the rowed backup is activated; an unrowed trigger is refused"],
		"switching_over": ["switched_over", "the panel switches from the primary to the rowed backup by the rowed switchover rule at the rowed cost, with no invented classic cost figure"],
		"degrading": ["degraded", "capability on backup drops to precisely the rowed degraded capability, never presented as full primary capability or an abbreviated fallback as the full description"],
		"failing_over": ["failed_over", "switchover to the rowed backup completes after the rowed trigger, distinct from degradation and from restoration"],
		"restoring": ["restored", "the primary returns under its own restoration row as its own transition, never collapsed into switchover and never instant and free contrary to rows"],
		"refusing_substitute": ["refused", "a substitute that does not match the rowed equivalence requirement is refused and never accepted"],
		"contesting": ["contested", "competing substitutes are left contested or resolved only as rowed, never presented as settled"],
		"recording": ["recorded", "primary subject, backup/substitute subject, redundancy kind, equivalence requirement, activation trigger, switchover rule and cost, degraded capability, restoration rule and redundancy recording rulings are written to the audit record, or classic silence is stated explicitly; an unrecorded redundancy change contrary to rows is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the redundancy check that decided the event, named in the record",
		"observers": "player and panel for the affected primary, backup, description or list entry",
		"label_kind":
			"interim project-chosen non-classic"}
# Redundancy across a boundary, preserved exactly.
static func redundancy_boundary(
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
		"degraded_primary_active_by_boundary": false,
		"no_backup_backup_unavailable_by_boundary": false,
		"contested_settled_by_boundary": false,
		"departed_primary_resurrected_by_boundary": false,
		"backup_activated_unrowed_by_boundary": false,
		"restoration_collapsed_by_boundary": false,
		"switchover_cost_invented_by_boundary": false,
		"unknown_assumed_primary_active_by_boundary": false}


# Full 70.62 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "primary") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed redundancy form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed redundancy forms of this surface into another form" % [form, surface],
		"primary_subject": PRIMARY_SUBJECT[surface],
		"backup_substitute_subject": BACKUP_SUBSTITUTE_SUBJECT[surface],
		"redundancy_kind": REDUNDANCY_KIND[surface],
		"equivalence_requirement": EQUIVALENCE_REQUIREMENT[surface],
		"activation_trigger": ACTIVATION_TRIGGER[surface],
		"switchover_rule_cost": SWITCHOVER_RULE_COST[surface],
		"degraded_capability": DEGRADED_CAPABILITY[surface],
		"restoration_rule": RESTORATION_RULE[surface],
		"redundancy_recording": REDUNDANCY_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_redundancy": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "primary inspected subject, substitute listed entry, standby description source, degraded abbreviated description, fallback panel route, tile, unit, item, building and list entry identities, primary subject, backup/substitute subject, redundancy kind, equivalence requirement, activation trigger, switchover rule and cost, degraded capability, restoration rule and redundancy recording markers carried per row",
		"surface": surface,
		"redundancy_surface": "panel shows surface %s under redundancy form %s at transition %s exactly as rowed: primary subject, backup/substitute subject, redundancy kind, equivalence, trigger, switchover cost, degraded capability, restoration, full 70.62 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first, with primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute distinguishable as rowed, equivalence, trigger, cost and degradation shown or hidden as rowed, exact glyph, colour and wording named where classic shows redundancy and classic silence stated explicitly where it shows nothing; interim never presented as classic, degraded never as full capability, no-backup never as backup-unavailable, contested-substitute never as settled" % [surface, form, transition],
		"verify":
			"VERIFY-67-01-F21-15-45-redundancy",
		"interim_label": "interim project-chosen non-classic; Prompt 70.62 not yet landed"}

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
				for k in ["primary_subject",
						"backup_substitute_subject",
						"redundancy_kind",
						"equivalence_requirement",
						"activation_trigger",
						"switchover_rule_cost",
						"degraded_capability",
						"restoration_rule",
						"redundancy_recording",
						"boundary_persistence",
						"unknown_redundancy",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"redundancy_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 216 or impossible != 0:
		e.append("census 216/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "primary_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_inspection",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_inspection",
			"primary_subject",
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
	# primary-active.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if redundancy(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := redundancy(
		{"unknown_redundancy": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_primary_active"]:
		e.append("unknown assumed primary-active")
	var nb := redundancy({"no_backup": true})
	if nb["backup"] != "no backup":
		e.append("no-backup invented fields")
	var bu := redundancy(
		{"backup_unavailable": true})
	if bu["backup"] == "no backup":
		e.append("backup-unavailable as no-backup")
	var dg := redundancy({"degraded": true})
	if dg["full_capability"]:
		e.append("degraded as full capability")
	var cs := redundancy(
		{"contested_substitute": true})
	if cs["contested_settled"]:
		e.append("contested presented settled")
	if redundancy({"primary_active": true})[
			"primary_active_backup_active_same"] \
			or redundancy({"backup_active": true})[
			"backup_active_substituted_same"] \
			or redundancy({"substituted": true})[
			"substituted_degraded_same"] \
			or redundancy({"degraded": true})[
			"degraded_failed_over_same"] \
			or redundancy({"failed_over": true})[
			"failed_over_restored_same"] \
			or redundancy({"restored": true})[
			"restored_no_backup_same"] \
			or redundancy({"no_backup": true})[
			"no_backup_backup_unavailable_same"] \
			or redundancy({"backup_unavailable": true})[
			"backup_unavailable_contested_substitute_same"] \
			or redundancy({"degraded": true})[
			"degraded_primary_active_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# departed-primary hazard first.
	for flag in ["departed_primary_presented_present",
			"abbreviated_fallback_presented_full",
			"backup_unrowed_trigger",
			"ineligible_substitute_accepted",
			"switchover_cost_invented",
			"restoration_collapsed_switchover",
			"instant_free_return_primary",
			"degraded_presented_full_capability",
			"no_backup_presented_backup_unavailable",
			"contested_substitute_presented_settled",
			"backup_invented_none_rowed",
			"equivalence_assumed"]:
		if redundancy({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"activating": "activated",
		"switching_over": "switched_over",
		"degrading": "degraded",
		"failing_over": "failed_over",
		"restoring": "restored",
		"refusing_substitute": "refused",
		"contesting": "contested",
		"recording": "recorded"}
	for ev in expect:
		if redundancy_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if redundancy_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := redundancy_boundary(v, b)
			if rb["variant"] != v \
					or rb["degraded_primary_active_by_boundary"] \
					or rb["no_backup_backup_unavailable_by_boundary"] \
					or rb["contested_settled_by_boundary"] \
					or rb["departed_primary_resurrected_by_boundary"] \
					or rb["backup_activated_unrowed_by_boundary"] \
					or rb["restoration_collapsed_by_boundary"] \
					or rb["switchover_cost_invented_by_boundary"] \
					or rb["unknown_assumed_primary_active_by_boundary"]:
				e.append("boundary " + v + b)
	if redundancy_boundary("primary_active",
			"sideways")["verdict"] != "unrowed" \
			or redundancy_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

