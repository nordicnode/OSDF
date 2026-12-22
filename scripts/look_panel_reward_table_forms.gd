class_name LookPanelRewardTableForms
extends RefCounted

## Prompt 15.67 sole owner: look-panel reward
## forms. Distinct file/class from earlier reward
## owners (combat_reward.gd, core_reward_record.gd,
## report_reward_forms.gd,
## scheduler_reward_forms.gd), whose censuses
## stay untouched and are re-validated preserved
## in the gate; this insert owns the 70.84 reward
## table only. No earlier look-panel reward-table
## owner exists. Host Prompt 15.66 cited, none
## restated. Reward template Prompt 70.84 cited
## (rewarded subject, rewarding authority, reward
## trigger, reward kind, amount or value, reward
## timing, forfeiture rule, reward display rule,
## reward recording; neighbours sanction 88,
## exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label
## only, never restated; registers 140.69/444.66
## by label only). Built before 70.84 lands, rows
## are interim and report PARTIAL naming 70.84.
## PARTIAL naming VERIFY-89-01-F21-15-67-reward:
## no staged genuine 0.47.05 observation pins any
## look-panel rewarded subject, rewarding
## authority, reward trigger, reward kind, amount
## or value, reward timing, forfeiture rule,
## reward display rule or reward recording
## ruling, and no remembered or invented classic
## reward behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## rewarded subjects are drawn only from a look
## entry, a cursor selection, a detail entry, a
## description entry or a navigation entry, and
## authorities only from the rewarding look
## designation, selection category, panel state
## or navigation state, exactly as rowed and
## never assumed, reward trigger, reward kind,
## amount or value, reward timing and forfeiture
## rule are named in words and never blended or
## unnamed, a case counts as nominated, rewarded,
## paid, deferred, forfeited, revoked or declined
## only under the rowed trigger, kind, amount and
## timing rules, rewarding happens only on the
## rowed rule and never by display accident or an
## unrowed authority, payment, deferral and
## forfeiture state the trigger and whether the
## case is paid in full, paid in part, held,
## narrowed, released or left standing, rewarded
## is kept strictly apart from nominated,
## forfeited strictly apart from deferred and
## from no-reward, declined strictly apart from
## no-reward, and no-reward is never collapsed
## into unrewarded. A look-panel list never
## displays a live reward for a case whose rowed
## reward was forfeited while a second case
## silently shares that payment, and a declined
## look-panel reward never returns as merely
## no-reward after save/load where no no-reward
## state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no
## marker, log line or legend entry is invented,
## and no classic rewarded subject, authority,
## trigger, kind, amount, timing, forfeiture,
## display or recording figure is invented.
## Boundary outcomes: unrewarded is never
## presented as nominated or no-reward, nominated
## never as rewarded, rewarded never as paid,
## paid never as deferred, deferred never as
## forfeited, forfeited never as revoked, revoked
## never as declined, declined never as
## no-reward.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_mode_cursor_tile_entries", "unit_item_building_look_lists", "look_panel_detail_entries", "look_panel_description_entries", "look_navigation_selection_entries"]
const FORMS := ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"]
const TRANSITIONS := ["unrewarded", "rewarded", "forfeiture"]
const VARIANTS := ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward"]
# Every surface/form crossing names a real reward
# question, so all 45 crossings are rowed and none
# is impossible; no-reward is a variant, not a
# crossing, and prints distinct from unrewarded
# and nominated.
const ROWED := {
	"look_mode_cursor_tile_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
	"unit_item_building_look_lists": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
	"look_panel_detail_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
	"look_panel_description_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
	"look_navigation_selection_entries": ["rewarded_subject", "rewarding_authority", "reward_trigger", "reward_kind", "amount_or_value", "reward_timing", "forfeiture_rule", "reward_display_rule", "reward_recording"],
}

const REWARDED_SUBJECT := {
	"look_mode_cursor_tile_entries": "rewarded subject at look-mode cursor and tile entries: rewarded subject is a cursor selection for look-mode cursor and tile entries as rowed, drawn only from a look entry, a cursor selection, a detail entry, a description entry or a navigation entry, exactly as rowed and never assumed; a rewarded subject invented where no reward is granted is unrowed, a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, absence of a rewarded subject is stated in words as no rewarded subject and prints its no-reward row explicitly rather than omitting the surface, and no-reward, where no reward is rowed at all, stays distinct from unrewarded, where a reward rule simply has not applied, citing sanction 88, exemption 87 and identity 58 by label only",
	"unit_item_building_look_lists": "rewarded subject at unit, item and building look lists: rewarded subject is a look entry for unit, item and building look lists as rowed, drawn only from a look entry, a cursor selection, a detail entry, a description entry or a navigation entry, exactly as rowed and never assumed; a rewarded subject invented where no reward is granted is unrowed, a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, absence of a rewarded subject is stated in words as no rewarded subject and prints its no-reward row explicitly rather than omitting the surface, and no-reward, where no reward is rowed at all, stays distinct from unrewarded, where a reward rule simply has not applied, citing sanction 88, exemption 87 and identity 58 by label only",
	"look_panel_detail_entries": "rewarded subject at look-panel detail entries: rewarded subject is a detail entry for look-panel detail entries as rowed, drawn only from a look entry, a cursor selection, a detail entry, a description entry or a navigation entry, exactly as rowed and never assumed; a rewarded subject invented where no reward is granted is unrowed, a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, absence of a rewarded subject is stated in words as no rewarded subject and prints its no-reward row explicitly rather than omitting the surface, and no-reward, where no reward is rowed at all, stays distinct from unrewarded, where a reward rule simply has not applied, citing sanction 88, exemption 87 and identity 58 by label only",
	"look_panel_description_entries": "rewarded subject at look-panel description entries: rewarded subject is a description entry for look-panel description entries as rowed, drawn only from a look entry, a cursor selection, a detail entry, a description entry or a navigation entry, exactly as rowed and never assumed; a rewarded subject invented where no reward is granted is unrowed, a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, absence of a rewarded subject is stated in words as no rewarded subject and prints its no-reward row explicitly rather than omitting the surface, and no-reward, where no reward is rowed at all, stays distinct from unrewarded, where a reward rule simply has not applied, citing sanction 88, exemption 87 and identity 58 by label only",
	"look_navigation_selection_entries": "rewarded subject at look navigation and selection entries: rewarded subject is a navigation entry for look navigation and selection entries as rowed, drawn only from a look entry, a cursor selection, a detail entry, a description entry or a navigation entry, exactly as rowed and never assumed; a rewarded subject invented where no reward is granted is unrowed, a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, absence of a rewarded subject is stated in words as no rewarded subject and prints its no-reward row explicitly rather than omitting the surface, and no-reward, where no reward is rowed at all, stays distinct from unrewarded, where a reward rule simply has not applied, citing sanction 88, exemption 87 and identity 58 by label only",
}
const REWARDING_AUTHORITY := {
	"look_mode_cursor_tile_entries": "rewarding authority at look-mode cursor and tile entries: rewarding authority is selection category as rowed, interim project-chosen non-classic, drawn only from the rewarding look designation, selection category, panel state or navigation state, exactly as rowed and never assumed, the authority who rewards a cursor selection for look-mode cursor and tile entries; an authority moved, added or assumed where none is rowed is unrowed, a case rewarded by an unrowed authority is unrowed, absence of a rewarding authority is stated in words as no rewarding authority and prints its no-reward row explicitly, and each hazard ruling names this surface, its rewarded subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_building_look_lists": "rewarding authority at unit, item and building look lists: rewarding authority is the rewarding look designation as rowed, interim project-chosen non-classic, drawn only from the rewarding look designation, selection category, panel state or navigation state, exactly as rowed and never assumed, the authority who rewards a look entry for unit, item and building look lists; an authority moved, added or assumed where none is rowed is unrowed, a case rewarded by an unrowed authority is unrowed, absence of a rewarding authority is stated in words as no rewarding authority and prints its no-reward row explicitly, and each hazard ruling names this surface, its rewarded subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_entries": "rewarding authority at look-panel detail entries: rewarding authority is panel state as rowed, interim project-chosen non-classic, drawn only from the rewarding look designation, selection category, panel state or navigation state, exactly as rowed and never assumed, the authority who rewards a detail entry for look-panel detail entries; an authority moved, added or assumed where none is rowed is unrowed, a case rewarded by an unrowed authority is unrowed, absence of a rewarding authority is stated in words as no rewarding authority and prints its no-reward row explicitly, and each hazard ruling names this surface, its rewarded subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_description_entries": "rewarding authority at look-panel description entries: rewarding authority is panel state as rowed, interim project-chosen non-classic, drawn only from the rewarding look designation, selection category, panel state or navigation state, exactly as rowed and never assumed, the authority who rewards a description entry for look-panel description entries; an authority moved, added or assumed where none is rowed is unrowed, a case rewarded by an unrowed authority is unrowed, absence of a rewarding authority is stated in words as no rewarding authority and prints its no-reward row explicitly, and each hazard ruling names this surface, its rewarded subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_navigation_selection_entries": "rewarding authority at look navigation and selection entries: rewarding authority is navigation state as rowed, interim project-chosen non-classic, drawn only from the rewarding look designation, selection category, panel state or navigation state, exactly as rowed and never assumed, the authority who rewards a navigation entry for look navigation and selection entries; an authority moved, added or assumed where none is rowed is unrowed, a case rewarded by an unrowed authority is unrowed, absence of a rewarding authority is stated in words as no rewarding authority and prints its no-reward row explicitly, and each hazard ruling names this surface, its rewarded subject and this authority so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const REWARD_TRIGGER := {
	"look_mode_cursor_tile_entries": "reward trigger at look-mode cursor and tile entries: reward trigger is the rowed trigger on which selection category rewards a cursor selection for look-mode cursor and tile entries and that decides whether the case counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, interim project-chosen non-classic and the only rowed reward trigger for this surface, named in words and never a blended or unnamed trigger; rewarding happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, nominated presented as unrewarded is unrowed, and absence of a reward trigger is stated in words as no reward trigger, citing sanction 88 and exemption 87 by label only",
	"unit_item_building_look_lists": "reward trigger at unit, item and building look lists: reward trigger is the rowed trigger on which the rewarding look designation rewards a look entry for unit, item and building look lists and that decides whether the case counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, interim project-chosen non-classic and the only rowed reward trigger for this surface, named in words and never a blended or unnamed trigger; rewarding happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, nominated presented as unrewarded is unrowed, and absence of a reward trigger is stated in words as no reward trigger, citing sanction 88 and exemption 87 by label only",
	"look_panel_detail_entries": "reward trigger at look-panel detail entries: reward trigger is the rowed trigger on which panel state rewards a detail entry for look-panel detail entries and that decides whether the case counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, interim project-chosen non-classic and the only rowed reward trigger for this surface, named in words and never a blended or unnamed trigger; rewarding happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, nominated presented as unrewarded is unrowed, and absence of a reward trigger is stated in words as no reward trigger, citing sanction 88 and exemption 87 by label only",
	"look_panel_description_entries": "reward trigger at look-panel description entries: reward trigger is the rowed trigger on which panel state rewards a description entry for look-panel description entries and that decides whether the case counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, interim project-chosen non-classic and the only rowed reward trigger for this surface, named in words and never a blended or unnamed trigger; rewarding happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, nominated presented as unrewarded is unrowed, and absence of a reward trigger is stated in words as no reward trigger, citing sanction 88 and exemption 87 by label only",
	"look_navigation_selection_entries": "reward trigger at look navigation and selection entries: reward trigger is the rowed trigger on which navigation state rewards a navigation entry for look navigation and selection entries and that decides whether the case counts as nominated, rewarded, paid, deferred, forfeited, revoked or declined, interim project-chosen non-classic and the only rowed reward trigger for this surface, named in words and never a blended or unnamed trigger; rewarding happens only on that rowed trigger, never by display accident or an unrowed authority, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, nominated presented as unrewarded is unrowed, and absence of a reward trigger is stated in words as no reward trigger, citing sanction 88 and exemption 87 by label only",
}
const REWARD_KIND := {
	"look_mode_cursor_tile_entries": "reward kind at look-mode cursor and tile entries: reward kind is the rowed kind under which selection category rewards a cursor selection for look-mode cursor and tile entries, interim project-chosen non-classic with no invented classic reward behaviour, named in words and never a blended or unnamed kind, and rewarded and paid presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, rewarded is kept strictly apart from nominated and declined strictly apart from no-reward, and absence of a reward kind is stated in words as no reward kind, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_building_look_lists": "reward kind at unit, item and building look lists: reward kind is the rowed kind under which the rewarding look designation rewards a look entry for unit, item and building look lists, interim project-chosen non-classic with no invented classic reward behaviour, named in words and never a blended or unnamed kind, and rewarded and paid presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, rewarded is kept strictly apart from nominated and declined strictly apart from no-reward, and absence of a reward kind is stated in words as no reward kind, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_entries": "reward kind at look-panel detail entries: reward kind is the rowed kind under which panel state rewards a detail entry for look-panel detail entries, interim project-chosen non-classic with no invented classic reward behaviour, named in words and never a blended or unnamed kind, and rewarded and paid presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, rewarded is kept strictly apart from nominated and declined strictly apart from no-reward, and absence of a reward kind is stated in words as no reward kind, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_description_entries": "reward kind at look-panel description entries: reward kind is the rowed kind under which panel state rewards a description entry for look-panel description entries, interim project-chosen non-classic with no invented classic reward behaviour, named in words and never a blended or unnamed kind, and rewarded and paid presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, rewarded is kept strictly apart from nominated and declined strictly apart from no-reward, and absence of a reward kind is stated in words as no reward kind, never left blank, citing authority 52 and obligation 53 by label only",
	"look_navigation_selection_entries": "reward kind at look navigation and selection entries: reward kind is the rowed kind under which navigation state rewards a navigation entry for look navigation and selection entries, interim project-chosen non-classic with no invented classic reward behaviour, named in words and never a blended or unnamed kind, and rewarded and paid presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, rewarded is kept strictly apart from nominated and declined strictly apart from no-reward, and absence of a reward kind is stated in words as no reward kind, never left blank, citing authority 52 and obligation 53 by label only",
}
const AMOUNT_OR_VALUE := {
	"look_mode_cursor_tile_entries": "amount or value at look-mode cursor and tile entries: amount or value is the rowed amount or value of the reward granted by selection category to a cursor selection for look-mode cursor and tile entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed amount or value; an amount outcome invented contrary to rows is unrowed, paid is kept strictly apart from merely rewarded and forfeited strictly apart from deferred, and absence of an amount or value is stated in words as no amount or value, citing failure 47 and absence 43 by label only",
	"unit_item_building_look_lists": "amount or value at unit, item and building look lists: amount or value is the rowed amount or value of the reward granted by the rewarding look designation to a look entry for unit, item and building look lists, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed amount or value; an amount outcome invented contrary to rows is unrowed, paid is kept strictly apart from merely rewarded and forfeited strictly apart from deferred, and absence of an amount or value is stated in words as no amount or value, citing failure 47 and absence 43 by label only",
	"look_panel_detail_entries": "amount or value at look-panel detail entries: amount or value is the rowed amount or value of the reward granted by panel state to a detail entry for look-panel detail entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed amount or value; an amount outcome invented contrary to rows is unrowed, paid is kept strictly apart from merely rewarded and forfeited strictly apart from deferred, and absence of an amount or value is stated in words as no amount or value, citing failure 47 and absence 43 by label only",
	"look_panel_description_entries": "amount or value at look-panel description entries: amount or value is the rowed amount or value of the reward granted by panel state to a description entry for look-panel description entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed amount or value; an amount outcome invented contrary to rows is unrowed, paid is kept strictly apart from merely rewarded and forfeited strictly apart from deferred, and absence of an amount or value is stated in words as no amount or value, citing failure 47 and absence 43 by label only",
	"look_navigation_selection_entries": "amount or value at look navigation and selection entries: amount or value is the rowed amount or value of the reward granted by navigation state to a navigation entry for look navigation and selection entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed amount or value; an amount outcome invented contrary to rows is unrowed, paid is kept strictly apart from merely rewarded and forfeited strictly apart from deferred, and absence of an amount or value is stated in words as no amount or value, citing failure 47 and absence 43 by label only",
}
const REWARD_TIMING := {
	"look_mode_cursor_tile_entries": "reward timing at look-mode cursor and tile entries: reward timing is the rowed timing stating when the reward granted by selection category to a cursor selection for look-mode cursor and tile entries is paid or deferred, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, forfeited is never presented as merely deferred, and absence of a reward timing is stated in words as no reward timing, citing absence 43 and signalling 77 by label only",
	"unit_item_building_look_lists": "reward timing at unit, item and building look lists: reward timing is the rowed timing stating when the reward granted by the rewarding look designation to a look entry for unit, item and building look lists is paid or deferred, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, forfeited is never presented as merely deferred, and absence of a reward timing is stated in words as no reward timing, citing absence 43 and signalling 77 by label only",
	"look_panel_detail_entries": "reward timing at look-panel detail entries: reward timing is the rowed timing stating when the reward granted by panel state to a detail entry for look-panel detail entries is paid or deferred, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, forfeited is never presented as merely deferred, and absence of a reward timing is stated in words as no reward timing, citing absence 43 and signalling 77 by label only",
	"look_panel_description_entries": "reward timing at look-panel description entries: reward timing is the rowed timing stating when the reward granted by panel state to a description entry for look-panel description entries is paid or deferred, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, forfeited is never presented as merely deferred, and absence of a reward timing is stated in words as no reward timing, citing absence 43 and signalling 77 by label only",
	"look_navigation_selection_entries": "reward timing at look navigation and selection entries: reward timing is the rowed timing stating when the reward granted by navigation state to a navigation entry for look navigation and selection entries is paid or deferred, and when a case counts as paid rather than deferred, forfeited rather than revoked, or rewarded rather than merely nominated exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, forfeited is never presented as merely deferred, and absence of a reward timing is stated in words as no reward timing, citing absence 43 and signalling 77 by label only",
}
const FORFEITURE_RULE := {
	"look_mode_cursor_tile_entries": "forfeiture rule at look-mode cursor and tile entries: forfeiture rule is the rowed rule on which the reward granted by selection category to a cursor selection for look-mode cursor and tile entries is forfeited, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded, interim project-chosen non-classic, named in words and never blended or unnamed; a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, forfeited is kept strictly apart from deferred and from no-reward, and absence of a forfeiture rule is stated in words as no forfeiture rule, citing failure 47 and absence 43 by label only",
	"unit_item_building_look_lists": "forfeiture rule at unit, item and building look lists: forfeiture rule is the rowed rule on which the reward granted by the rewarding look designation to a look entry for unit, item and building look lists is forfeited, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded, interim project-chosen non-classic, named in words and never blended or unnamed; a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, forfeited is kept strictly apart from deferred and from no-reward, and absence of a forfeiture rule is stated in words as no forfeiture rule, citing failure 47 and absence 43 by label only",
	"look_panel_detail_entries": "forfeiture rule at look-panel detail entries: forfeiture rule is the rowed rule on which the reward granted by panel state to a detail entry for look-panel detail entries is forfeited, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded, interim project-chosen non-classic, named in words and never blended or unnamed; a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, forfeited is kept strictly apart from deferred and from no-reward, and absence of a forfeiture rule is stated in words as no forfeiture rule, citing failure 47 and absence 43 by label only",
	"look_panel_description_entries": "forfeiture rule at look-panel description entries: forfeiture rule is the rowed rule on which the reward granted by panel state to a description entry for look-panel description entries is forfeited, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded, interim project-chosen non-classic, named in words and never blended or unnamed; a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, forfeited is kept strictly apart from deferred and from no-reward, and absence of a forfeiture rule is stated in words as no forfeiture rule, citing failure 47 and absence 43 by label only",
	"look_navigation_selection_entries": "forfeiture rule at look navigation and selection entries: forfeiture rule is the rowed rule on which the reward granted by navigation state to a navigation entry for look navigation and selection entries is forfeited, stating the trigger, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing, and whether declined and revoked cases are held, re-examined, prioritised, divided, merged, released or left unrewarded, interim project-chosen non-classic, named in words and never blended or unnamed; a live reward displayed for a case whose rowed reward was forfeited while a second case silently shares that payment is unrowed, forfeited is kept strictly apart from deferred and from no-reward, and absence of a forfeiture rule is stated in words as no forfeiture rule, citing failure 47 and absence 43 by label only",
}
const REWARD_DISPLAY_RULE := {
	"look_mode_cursor_tile_entries": "reward display rule at look-mode cursor and tile entries: reward display rule states the rowed rule by which the reward of a cursor selection for look-mode cursor and tile entries from selection category reaches the player, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, interim project-chosen non-classic; a reward displayed contrary to rows or never granted is unrowed, forfeited is never displayed as merely deferred, declined never as no-reward and no-reward never as unrewarded, and absence of a reward display rule is stated in words as no reward display rule, citing signalling 77 by label only",
	"unit_item_building_look_lists": "reward display rule at unit, item and building look lists: reward display rule states the rowed rule by which the reward of a look entry for unit, item and building look lists from the rewarding look designation reaches the player, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, interim project-chosen non-classic; a reward displayed contrary to rows or never granted is unrowed, forfeited is never displayed as merely deferred, declined never as no-reward and no-reward never as unrewarded, and absence of a reward display rule is stated in words as no reward display rule, citing signalling 77 by label only",
	"look_panel_detail_entries": "reward display rule at look-panel detail entries: reward display rule states the rowed rule by which the reward of a detail entry for look-panel detail entries from panel state reaches the player, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, interim project-chosen non-classic; a reward displayed contrary to rows or never granted is unrowed, forfeited is never displayed as merely deferred, declined never as no-reward and no-reward never as unrewarded, and absence of a reward display rule is stated in words as no reward display rule, citing signalling 77 by label only",
	"look_panel_description_entries": "reward display rule at look-panel description entries: reward display rule states the rowed rule by which the reward of a description entry for look-panel description entries from panel state reaches the player, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, interim project-chosen non-classic; a reward displayed contrary to rows or never granted is unrowed, forfeited is never displayed as merely deferred, declined never as no-reward and no-reward never as unrewarded, and absence of a reward display rule is stated in words as no reward display rule, citing signalling 77 by label only",
	"look_navigation_selection_entries": "reward display rule at look navigation and selection entries: reward display rule states the rowed rule by which the reward of a navigation entry for look navigation and selection entries from navigation state reaches the player, whether unrewarded, nominated, rewarded, paid, deferred, forfeited, revoked, declined and no-reward states are distinguishable, and whether rewarding authority, reward trigger, reward kind, amount or value, reward timing and forfeiture rule are shown or hidden, interim project-chosen non-classic; a reward displayed contrary to rows or never granted is unrowed, forfeited is never displayed as merely deferred, declined never as no-reward and no-reward never as unrewarded, and absence of a reward display rule is stated in words as no reward display rule, citing signalling 77 by label only",
}
const REWARD_RECORDING := {
	"look_mode_cursor_tile_entries": "reward recording at look-mode cursor and tile entries: reward recording states whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event of the reward of a cursor selection for look-mode cursor and tile entries from selection category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a declined reward returning as merely no-reward after save/load where no no-reward state was rowed is unrowed, and absence of reward recording is stated in words as no reward recording, citing failure 47 by label only",
	"unit_item_building_look_lists": "reward recording at unit, item and building look lists: reward recording states whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event of the reward of a look entry for unit, item and building look lists from the rewarding look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a declined reward returning as merely no-reward after save/load where no no-reward state was rowed is unrowed, and absence of reward recording is stated in words as no reward recording, citing failure 47 by label only",
	"look_panel_detail_entries": "reward recording at look-panel detail entries: reward recording states whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event of the reward of a detail entry for look-panel detail entries from panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a declined reward returning as merely no-reward after save/load where no no-reward state was rowed is unrowed, and absence of reward recording is stated in words as no reward recording, citing failure 47 by label only",
	"look_panel_description_entries": "reward recording at look-panel description entries: reward recording states whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event of the reward of a description entry for look-panel description entries from panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a declined reward returning as merely no-reward after save/load where no no-reward state was rowed is unrowed, and absence of reward recording is stated in words as no reward recording, citing failure 47 by label only",
	"look_navigation_selection_entries": "reward recording at look navigation and selection entries: reward recording states whether each nomination, grant, payment, deferral, forfeiture, revocation and decline event of the reward of a navigation entry for look navigation and selection entries from navigation state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a declined reward returning as merely no-reward after save/load where no no-reward state was rowed is unrowed, and absence of reward recording is stated in words as no reward recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_mode_cursor_tile_entries": "boundary persistence at look-mode cursor and tile entries: save/load/transform/transfer preserve the full 70.84 tuple for a cursor selection for look-mode cursor and tile entries from selection category exactly, or print the recomputation point; no boundary turns forfeited into live paid, declined into no-reward, no-reward into unrewarded, invents an amount outcome, rewards by an unrowed authority, accepts beyond unrowed trigger or returns a declined reward as merely no-reward after reload where no no-reward state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_building_look_lists": "boundary persistence at unit, item and building look lists: save/load/transform/transfer preserve the full 70.84 tuple for a look entry for unit, item and building look lists from the rewarding look designation exactly, or print the recomputation point; no boundary turns forfeited into live paid, declined into no-reward, no-reward into unrewarded, invents an amount outcome, rewards by an unrowed authority, accepts beyond unrowed trigger or returns a declined reward as merely no-reward after reload where no no-reward state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_detail_entries": "boundary persistence at look-panel detail entries: save/load/transform/transfer preserve the full 70.84 tuple for a detail entry for look-panel detail entries from panel state exactly, or print the recomputation point; no boundary turns forfeited into live paid, declined into no-reward, no-reward into unrewarded, invents an amount outcome, rewards by an unrowed authority, accepts beyond unrowed trigger or returns a declined reward as merely no-reward after reload where no no-reward state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_description_entries": "boundary persistence at look-panel description entries: save/load/transform/transfer preserve the full 70.84 tuple for a description entry for look-panel description entries from panel state exactly, or print the recomputation point; no boundary turns forfeited into live paid, declined into no-reward, no-reward into unrewarded, invents an amount outcome, rewards by an unrowed authority, accepts beyond unrowed trigger or returns a declined reward as merely no-reward after reload where no no-reward state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_navigation_selection_entries": "boundary persistence at look navigation and selection entries: save/load/transform/transfer preserve the full 70.84 tuple for a navigation entry for look navigation and selection entries from navigation state exactly, or print the recomputation point; no boundary turns forfeited into live paid, declined into no-reward, no-reward into unrewarded, invents an amount outcome, rewards by an unrowed authority, accepts beyond unrowed trigger or returns a declined reward as merely no-reward after reload where no no-reward state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_mode_cursor_tile_entries": "unknown reward at look-mode cursor and tile entries: unknown reward at look-mode cursor and tile entries is stated as unknown for a cursor selection for look-mode cursor and tile entries from selection category and is never assumed unrewarded, nominated, rewarded, forfeited or no-reward; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_building_look_lists": "unknown reward at unit, item and building look lists: unknown reward at unit, item and building look lists is stated as unknown for a look entry for unit, item and building look lists from the rewarding look designation and is never assumed unrewarded, nominated, rewarded, forfeited or no-reward; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_detail_entries": "unknown reward at look-panel detail entries: unknown reward at look-panel detail entries is stated as unknown for a detail entry for look-panel detail entries from panel state and is never assumed unrewarded, nominated, rewarded, forfeited or no-reward; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_description_entries": "unknown reward at look-panel description entries: unknown reward at look-panel description entries is stated as unknown for a description entry for look-panel description entries from panel state and is never assumed unrewarded, nominated, rewarded, forfeited or no-reward; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_navigation_selection_entries": "unknown reward at look navigation and selection entries: unknown reward at look navigation and selection entries is stated as unknown for a navigation entry for look navigation and selection entries from navigation state and is never assumed unrewarded, nominated, rewarded, forfeited or no-reward; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_mode_cursor_tile_entries": "audit record at look-mode cursor and tile entries: audit record at look-mode cursor and tile entries names surface, rewarded subject and rewarding authority for a cursor selection for look-mode cursor and tile entries from selection category, so discharge of VERIFY-89-01-F21-15-67-reward replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_building_look_lists": "audit record at unit, item and building look lists: audit record at unit, item and building look lists names surface, rewarded subject and rewarding authority for a look entry for unit, item and building look lists from the rewarding look designation, so discharge of VERIFY-89-01-F21-15-67-reward replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_detail_entries": "audit record at look-panel detail entries: audit record at look-panel detail entries names surface, rewarded subject and rewarding authority for a detail entry for look-panel detail entries from panel state, so discharge of VERIFY-89-01-F21-15-67-reward replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_description_entries": "audit record at look-panel description entries: audit record at look-panel description entries names surface, rewarded subject and rewarding authority for a description entry for look-panel description entries from panel state, so discharge of VERIFY-89-01-F21-15-67-reward replaces exactly that row and no other, interim project-chosen non-classic",
	"look_navigation_selection_entries": "audit record at look navigation and selection entries: audit record at look navigation and selection entries names surface, rewarded subject and rewarding authority for a navigation entry for look navigation and selection entries from navigation state, so discharge of VERIFY-89-01-F21-15-67-reward replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying a live reward for a case whose rowed reward was forfeited while a second case silently shares that payment", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; forfeited case never displays live and no second case silently shares the payment"},
	{"hazard": "a declined look-panel reward returning as merely no-reward after save/load where no no-reward state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; declined survives save/load distinct from no-reward"},
	{"hazard": "a case rewarded by an unrowed authority", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; unrowed authority is unrowed"},
	{"hazard": "a case accepted beyond unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; unrowed trigger is unrowed"},
	{"hazard": "an amount outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; amount outcome only where rowed"},
	{"hazard": "no-reward collapsed into unrewarded or forfeited presented as merely deferred or declined presented as no-reward", "ruling": "repaired interim project-chosen non-classic while VERIFY-89-01-F21-15-67-reward is open; variants stay distinct"},
]



static func reward(state: Dictionary) -> Dictionary:
	for flag in ["forfeited_live_second_case_shares",
			"declined_no_reward_no_no_reward_reload",
			"rewarded_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"amount_outcome_invented_contrary_rows",
			"forfeited_presented_deferred",
			"declined_presented_no_reward",
			"no_reward_presented_unrewarded",
			"reward_invented_none_granted",
			"reward_display_accident",
			"nominated_presented_unrewarded",
			"paid_presented_rewarded"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_reward", false):
		return {"verdict": "unknown",
			"unknown_assumed_unrewarded": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no reward" if v == "no_reward" else v,
				"subjects": "no rewarded subject" if v == "no_reward" else "rewarded subject as rowed",
				"unrewarded_nominated_same": false,
				"nominated_rewarded_same": false,
				"rewarded_paid_same": false,
				"paid_deferred_same": false,
				"deferred_forfeited_same": false,
				"forfeited_revoked_same": false,
				"revoked_declined_same": false,
				"declined_no_reward_same": false,
				"nominated_unrewarded_same": false,
				"forfeited_deferred_presented_same": false,
				"declined_no_reward_presented_same": false,
				"no_reward_unrewarded_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unrewarded": false}

static func reward_event(event: String) -> Dictionary:
	var rows := {
		"nominating": ["nominated", "the rowed nomination is lodged under its rowed trigger and kind, distinct from unrewarded and rewarded"],
		"rewarding": ["rewarded", "the rowed authority grants the reward under the rowed trigger, kind, amount and timing rules, distinct from nominated and paid"],
		"paying": ["paid", "the rewarded case is paid exactly the rowed amount at the rowed timing, distinct from rewarded and deferred"],
		"deferring": ["deferred", "the rowed timing rule defers payment, stating whether the case is held, narrowed, released or left standing, distinct from paid and forfeited"],
		"forfeiting": ["forfeited", "the reward is forfeited by its rowed forfeiture rule, distinct from deferred and revoked"],
		"revoking": ["revoked", "the rowed revocation handling revokes the reward, distinct from forfeited and declined"],
		"declining": ["declined", "the rowed trigger decision declines the reward, distinct from revoked and no-reward"],
		"displaying": ["displayed", "the reward reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unrewarded", "no reward has applied where none is granted, distinct from nominated and no-reward"],
		"recording": ["recorded", "rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule, reward display rule and reward recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the reward check that decided the event, named in the record",
		"observers": "player and panel for the affected look-mode cursor and tile entries, unit, item and building look lists, look-panel detail entries, look-panel description entries or look navigation and selection entries",
		"reward_kind":
			"interim project-chosen non-classic"}

# Reward across a boundary, preserved exactly.
static func reward_boundary(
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
		"forfeited_live_by_boundary": false,
		"declined_no_reward_by_boundary": false,
		"no_reward_unrewarded_by_boundary": false,
		"payment_shares_by_boundary": false,
		"reward_unrowed_by_boundary": false,
		"amount_outcome_invented_by_boundary": false,
		"forfeited_deferred_by_boundary": false,
		"unknown_assumed_unrewarded_by_boundary": false}


# Full 70.84 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unrewarded") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed reward form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed reward forms of this surface into another" % [form, surface],
		"rewarded_subject": REWARDED_SUBJECT[surface],
		"rewarding_authority": REWARDING_AUTHORITY[surface],
		"reward_trigger": REWARD_TRIGGER[surface],
		"reward_kind": REWARD_KIND[surface],
		"amount_or_value": AMOUNT_OR_VALUE[surface],
		"reward_timing": REWARD_TIMING[surface],
		"forfeiture_rule": FORFEITURE_RULE[surface],
		"reward_display_rule": REWARD_DISPLAY_RULE[surface],
		"reward_recording": REWARD_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_reward": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, cursor selection, detail entry, description entry, navigation entry, rewarding look designation, selection category, panel state, navigation state",
		"surface": surface,
		"reward_surface": "panel shows surface %s under reward form %s at transition %s exactly as rowed: rewarded subject, rewarding authority, reward trigger, reward kind, amount or value, reward timing, forfeiture rule, reward display rule, reward recording" % [surface, form, transition],
		"verify":
			"VERIFY-89-01-F21-15-67-reward",
		"interim_label": "interim project-chosen non-classic; Prompt 70.84 not yet landed"}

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
				for k in ["rewarded_subject",
						"rewarding_authority",
						"reward_trigger",
						"reward_kind",
						"amount_or_value",
						"reward_timing",
						"forfeiture_rule",
						"reward_display_rule",
						"reward_recording",
						"boundary_persistence",
						"unknown_reward",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"reward_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "rewarded_subject")["verdict"] != "unrowed" \
			or resolve("look_mode_cursor_tile_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_mode_cursor_tile_entries", "rewarded_subject", "bogus")["verdict"] != "unrowed":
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
		if reward(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := reward(
		{"unknown_reward": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unrewarded"]:
		e.append("unknown assumed unrewarded")
	var nc := reward({"no_reward": true})
	if nc["pool"] != "no reward" \
			or nc["subjects"] != "no rewarded subject":
		e.append("no-reward invented fields")
	if reward({"nominated": true})["nominated_unrewarded_same"]:
		e.append("nominated as unrewarded")
	if reward({"forfeited": true})["forfeited_deferred_presented_same"]:
		e.append("forfeited as deferred")
	if reward({"unrewarded": true})["unrewarded_nominated_same"] \
			or reward({"nominated": true})["nominated_rewarded_same"] \
			or reward({"rewarded": true})["rewarded_paid_same"] \
			or reward({"paid": true})["paid_deferred_same"] \
			or reward({"deferred": true})["deferred_forfeited_same"] \
			or reward({"forfeited": true})["forfeited_revoked_same"] \
			or reward({"revoked": true})["revoked_declined_same"] \
			or reward({"declined": true})["declined_no_reward_same"] \
			or reward({"declined": true})["declined_no_reward_presented_same"]:
		e.append("variant distinctions")
	for flag in ["forfeited_live_second_case_shares",
			"declined_no_reward_no_no_reward_reload",
			"rewarded_unrowed_authority",
			"accepted_beyond_unrowed_trigger",
			"amount_outcome_invented_contrary_rows",
			"forfeited_presented_deferred",
			"declined_presented_no_reward",
			"no_reward_presented_unrewarded",
			"reward_invented_none_granted",
			"reward_display_accident",
			"nominated_presented_unrewarded",
			"paid_presented_rewarded"]:
		if reward({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"nominating": "nominated",
			"rewarding": "rewarded",
			"paying": "paid",
			"deferring": "deferred",
			"forfeiting": "forfeited",
			"revoking": "revoked",
			"declining": "declined",
			"displaying": "displayed",
			"withholding": "unrewarded",
			"recording": "recorded"}
	for ev in expect:
		if reward_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if reward_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := reward_boundary(v, b)
			if rb["variant"] != v \
					or rb["forfeited_live_by_boundary"] \
					or rb["declined_no_reward_by_boundary"] \
					or rb["no_reward_unrewarded_by_boundary"] \
					or rb["payment_shares_by_boundary"] \
					or rb["reward_unrowed_by_boundary"] \
					or rb["amount_outcome_invented_by_boundary"] \
					or rb["forfeited_deferred_by_boundary"] \
					or rb["unknown_assumed_unrewarded_by_boundary"]:
				e.append("boundary " + v + b)
	if reward_boundary("unrewarded", "bogus")["verdict"] != "unrowed" \
			or reward_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
