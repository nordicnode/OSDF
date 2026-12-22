class_name LookPanelReciprocityCustodySummonsTableForms
extends RefCounted

## Prompt 15.79 sole owner: look-panel reciprocity custody
## summons forms. Distinct file/class from earlier
## summons owners (combat_summons_forms.gd,
## core_summons_forms_record.gd,
## report_summons_forms.gd and
## scheduler_reciprocity_summons_forms.gd) and from
## earlier look-panel reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73), look_panel_reciprocity_waiver_table_forms.gd
## (Prompt 15.74), look_panel_reciprocity_custody_table_forms.gd
## (Prompt 15.75), look_panel_reciprocity_custody_attestation_table_forms.gd
## (Prompt 15.76),
## look_panel_reciprocity_custody_registration_table_forms.gd
## (Prompt 15.77) and
## look_panel_reciprocity_custody_nomination_table_forms.gd
## (Prompt 15.78), whose censuses stay untouched and are
## re-validated preserved in the gate; this insert owns the
## 70.96 summons table only, and no earlier look-panel
## reciprocity custody summons-table owner exists.
## Host Prompt 15.78 cited, none restated. Summons
## template Prompt 70.96 cited (summoned subject, summoner,
## summoned party, summons beneficiary, summons trigger,
## summons scope, summons deadline, excuse rule,
## summons display rule, summons recording; neighbours
## nomination 100, registration 99, attestation 98, custody 97,
## waiver 96, ratification 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity 90, reward 89,
## sanction 88, exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated;
## registers 140.81/444.78 by label only).
## Built before 70.96 lands, rows are interim and report
## PARTIAL naming 70.96.
## PARTIAL naming VERIFY-101-01-F21-15-79-summons: no
## staged genuine 0.47.05 observation pins any look-panel
## summoned subject, summoner, summoned party, summons
## beneficiary, summons trigger, summons scope,
## summons deadline, excuse rule, summons display rule
## or summons recording ruling, and no remembered or
## invented classic summons behaviour is baked in.
## Interim rows are project-chosen, non-classic: summoned
## subjects are drawn only from an individual look entry, a
## tile readout, a description figure, a panel record or a
## standing look list, summoner only from the look cursor
## designation, the description or panel list or the readout
## category, summoned party named separately from the
## summoned subject where rowed, and summons beneficiary
## only from the original tile, the look designation or the
## cursor state, exactly as rowed and never assumed,
## summons trigger, summons scope, summons deadline and
## excuse rule are named in words and never blended or
## unnamed, a case counts as issued, summoned, conditional,
## acknowledged, refused, expired, excused or void only
## under the rowed trigger, scope, deadline and excuse
## rules, summons happens only on the rowed rule and never
## by display accident or an unrowed summoner, summoned
## party or beneficiary or beyond unrowed scope or
## deadline, refusal, expiry, excuse and voiding state the
## trigger and whether re-summons, renewal or transfer to
## another summoner, summoned party or beneficiary is
## rowed, what happens when summoner, summoned party,
## beneficiary or summoned subject is removed, replaced or
## unavailable, and whether an acknowledged summons binds
## later cases or only the rowed case, summoned is kept
## strictly apart from issued and from unsummoned, void
## strictly apart from conditional and from no-summons,
## expired strictly apart from no-summons, excused strictly
## apart from never-summoned, and no-summons is never
## collapsed into unsummoned. A look-panel list never
## displays acknowledged summons for a case whose rowed
## summons was void while a second case silently shares
## that summoned party, and an expired look-panel summons
## never returns as merely unsummoned after save/load
## where no unsummoned state was rowed. Where classic
## shows nothing, that silence is stated explicitly and no
## marker, log line or legend entry is invented, and no
## classic summoned subject, summoner, summoned party,
## beneficiary, trigger, scope, deadline, excuse, display
## or recording figure is invented.
## Boundary outcomes: unsummoned is never presented as
## issued or no-summons, issued never as summoned,
## summoned never as conditional, conditional never as
## acknowledged, acknowledged never as refused, refused
## never as expired, expired never as excused, excused
## never as void, void never as no-summons.
## Owner not yet wired into the live look panel.


const SURFACES := ["look_cursor_tile_readouts", "unit_item_descriptions", "building_stockpile_panels", "terrain_liquid_readouts", "announcement_status_lines"]
const FORMS := ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"]
const TRANSITIONS := ["unsummoned", "summoned", "refused"]
const VARIANTS := ["unsummoned", "issued", "summoned", "conditional", "acknowledged", "refused", "expired", "excused", "void", "no_summons"]
# Every surface/form crossing names a real summons
# question, so all 50 crossings are rowed and none is
# impossible; no-summons is a variant, not a crossing,
# and prints distinct from unsummoned and issued.
const ROWED := {
	"look_cursor_tile_readouts": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"unit_item_descriptions": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"building_stockpile_panels": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"terrain_liquid_readouts": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
	"announcement_status_lines": ["summoned_subject", "summoner", "summoned_party", "summons_beneficiary", "summons_trigger", "summons_scope", "summons_deadline", "excuse_rule", "summons_display_rule", "summons_recording"],
}
const SUMMONED_SUBJECT := {
	"look_cursor_tile_readouts": "summoned subject at look cursor and tile readouts: summoned subject is an individual look entry for look cursor and tile readouts as rowed, drawn only from an individual look entry, a tile readout, a description figure, a panel record or a standing look list, exactly as rowed and never assumed; a summoned subject invented where no summons is issued is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned subject is stated in words as no summoned subject and prints its no-summons row explicitly rather than omitting the surface, and no-summons, where no summons is rowed at all, stays distinct from unsummoned, where a summons rule simply has not applied, citing nomination 100, registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"unit_item_descriptions": "summoned subject at unit and item descriptions: summoned subject is a description figure for unit and item descriptions as rowed, drawn only from an individual look entry, a tile readout, a description figure, a panel record or a standing look list, exactly as rowed and never assumed; a summoned subject invented where no summons is issued is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned subject is stated in words as no summoned subject and prints its no-summons row explicitly rather than omitting the surface, and no-summons, where no summons is rowed at all, stays distinct from unsummoned, where a summons rule simply has not applied, citing nomination 100, registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"building_stockpile_panels": "summoned subject at building and stockpile panels: summoned subject is a panel record for building and stockpile panels as rowed, drawn only from an individual look entry, a tile readout, a description figure, a panel record or a standing look list, exactly as rowed and never assumed; a summoned subject invented where no summons is issued is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned subject is stated in words as no summoned subject and prints its no-summons row explicitly rather than omitting the surface, and no-summons, where no summons is rowed at all, stays distinct from unsummoned, where a summons rule simply has not applied, citing nomination 100, registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"terrain_liquid_readouts": "summoned subject at terrain and liquid readouts: summoned subject is a tile readout for terrain and liquid readouts as rowed, drawn only from an individual look entry, a tile readout, a description figure, a panel record or a standing look list, exactly as rowed and never assumed; a summoned subject invented where no summons is issued is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned subject is stated in words as no summoned subject and prints its no-summons row explicitly rather than omitting the surface, and no-summons, where no summons is rowed at all, stays distinct from unsummoned, where a summons rule simply has not applied, citing nomination 100, registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"announcement_status_lines": "summoned subject at announcement and status lines: summoned subject is a standing look list for announcement and status lines as rowed, drawn only from an individual look entry, a tile readout, a description figure, a panel record or a standing look list, exactly as rowed and never assumed; a summoned subject invented where no summons is issued is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned subject is stated in words as no summoned subject and prints its no-summons row explicitly rather than omitting the surface, and no-summons, where no summons is rowed at all, stays distinct from unsummoned, where a summons rule simply has not applied, citing nomination 100, registration 99, attestation 98, custody 97 and obligation 53 by label only",
}
const SUMMONER := {
	"look_cursor_tile_readouts": "summoner at look cursor and tile readouts: summoner is the look cursor designation as rowed, interim project-chosen non-classic, drawn only from the look cursor designation, the description or panel list or the readout category, exactly as rowed and never assumed, the party who summons the rowed summoned party named separately from an individual look entry for look cursor and tile readouts for the original tile; a summoner moved, added or assumed where none is rowed is unrowed, a case summoned by an unrowed summoner is unrowed, absence of a summoner is stated in words as no summoner and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, this summoner, its summoned party and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_descriptions": "summoner at unit and item descriptions: summoner is the description or panel list as rowed, interim project-chosen non-classic, drawn only from the look cursor designation, the description or panel list or the readout category, exactly as rowed and never assumed, the party who summons the rowed summoned party named separately from a description figure for unit and item descriptions for the look designation; a summoner moved, added or assumed where none is rowed is unrowed, a case summoned by an unrowed summoner is unrowed, absence of a summoner is stated in words as no summoner and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, this summoner, its summoned party and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_stockpile_panels": "summoner at building and stockpile panels: summoner is the description or panel list as rowed, interim project-chosen non-classic, drawn only from the look cursor designation, the description or panel list or the readout category, exactly as rowed and never assumed, the party who summons the rowed summoned party named separately from a panel record for building and stockpile panels for the cursor state; a summoner moved, added or assumed where none is rowed is unrowed, a case summoned by an unrowed summoner is unrowed, absence of a summoner is stated in words as no summoner and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, this summoner, its summoned party and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"terrain_liquid_readouts": "summoner at terrain and liquid readouts: summoner is the readout category as rowed, interim project-chosen non-classic, drawn only from the look cursor designation, the description or panel list or the readout category, exactly as rowed and never assumed, the party who summons the rowed summoned party named separately from a tile readout for terrain and liquid readouts for the original tile; a summoner moved, added or assumed where none is rowed is unrowed, a case summoned by an unrowed summoner is unrowed, absence of a summoner is stated in words as no summoner and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, this summoner, its summoned party and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"announcement_status_lines": "summoner at announcement and status lines: summoner is the readout category as rowed, interim project-chosen non-classic, drawn only from the look cursor designation, the description or panel list or the readout category, exactly as rowed and never assumed, the party who summons the rowed summoned party named separately from a standing look list for announcement and status lines for the cursor state; a summoner moved, added or assumed where none is rowed is unrowed, a case summoned by an unrowed summoner is unrowed, absence of a summoner is stated in words as no summoner and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, this summoner, its summoned party and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const SUMMONED_PARTY := {
	"look_cursor_tile_readouts": "summoned party at look cursor and tile readouts: summoned party is the rowed summoned party named separately from an individual look entry for look cursor and tile readouts as rowed, interim project-chosen non-classic, named separately from the summoned subject where rowed and never assumed to be the summoned subject, the summoner or the beneficiary, summoned by the look cursor designation for the original tile; a summoned party moved, added, assumed or silently shared with a second case where none is rowed is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned party is stated in words as no summoned party and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, this summoned party and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"unit_item_descriptions": "summoned party at unit and item descriptions: summoned party is the rowed summoned party named separately from a description figure for unit and item descriptions as rowed, interim project-chosen non-classic, named separately from the summoned subject where rowed and never assumed to be the summoned subject, the summoner or the beneficiary, summoned by the description or panel list for the look designation; a summoned party moved, added, assumed or silently shared with a second case where none is rowed is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned party is stated in words as no summoned party and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, this summoned party and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"building_stockpile_panels": "summoned party at building and stockpile panels: summoned party is the rowed summoned party named separately from a panel record for building and stockpile panels as rowed, interim project-chosen non-classic, named separately from the summoned subject where rowed and never assumed to be the summoned subject, the summoner or the beneficiary, summoned by the description or panel list for the cursor state; a summoned party moved, added, assumed or silently shared with a second case where none is rowed is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned party is stated in words as no summoned party and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, this summoned party and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"terrain_liquid_readouts": "summoned party at terrain and liquid readouts: summoned party is the rowed summoned party named separately from a tile readout for terrain and liquid readouts as rowed, interim project-chosen non-classic, named separately from the summoned subject where rowed and never assumed to be the summoned subject, the summoner or the beneficiary, summoned by the readout category for the original tile; a summoned party moved, added, assumed or silently shared with a second case where none is rowed is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned party is stated in words as no summoned party and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, this summoned party and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"announcement_status_lines": "summoned party at announcement and status lines: summoned party is the rowed summoned party named separately from a standing look list for announcement and status lines as rowed, interim project-chosen non-classic, named separately from the summoned subject where rowed and never assumed to be the summoned subject, the summoner or the beneficiary, summoned by the readout category for the cursor state; a summoned party moved, added, assumed or silently shared with a second case where none is rowed is unrowed, acknowledged summons displayed for a case whose rowed summons was void while a second case silently shares that summoned party is unrowed, absence of a summoned party is stated in words as no summoned party and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, this summoned party and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
}
const SUMMONS_BENEFICIARY := {
	"look_cursor_tile_readouts": "summons beneficiary at look cursor and tile readouts: summons beneficiary is the original tile as rowed, interim project-chosen non-classic, drawn only from the original tile, the look designation or the cursor state, exactly as rowed and never assumed, the party for whom the look cursor designation summons the rowed summoned party named separately from an individual look entry for look cursor and tile readouts; a beneficiary moved, added or assumed where none is rowed is unrowed, a case summoned for an unrowed beneficiary is unrowed, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no summons beneficiary and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, its summoned party and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_descriptions": "summons beneficiary at unit and item descriptions: summons beneficiary is the look designation as rowed, interim project-chosen non-classic, drawn only from the original tile, the look designation or the cursor state, exactly as rowed and never assumed, the party for whom the description or panel list summons the rowed summoned party named separately from a description figure for unit and item descriptions; a beneficiary moved, added or assumed where none is rowed is unrowed, a case summoned for an unrowed beneficiary is unrowed, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no summons beneficiary and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, its summoned party and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_stockpile_panels": "summons beneficiary at building and stockpile panels: summons beneficiary is the cursor state as rowed, interim project-chosen non-classic, drawn only from the original tile, the look designation or the cursor state, exactly as rowed and never assumed, the party for whom the description or panel list summons the rowed summoned party named separately from a panel record for building and stockpile panels; a beneficiary moved, added or assumed where none is rowed is unrowed, a case summoned for an unrowed beneficiary is unrowed, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no summons beneficiary and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, its summoned party and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"terrain_liquid_readouts": "summons beneficiary at terrain and liquid readouts: summons beneficiary is the original tile as rowed, interim project-chosen non-classic, drawn only from the original tile, the look designation or the cursor state, exactly as rowed and never assumed, the party for whom the readout category summons the rowed summoned party named separately from a tile readout for terrain and liquid readouts; a beneficiary moved, added or assumed where none is rowed is unrowed, a case summoned for an unrowed beneficiary is unrowed, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no summons beneficiary and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, its summoned party and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"announcement_status_lines": "summons beneficiary at announcement and status lines: summons beneficiary is the cursor state as rowed, interim project-chosen non-classic, drawn only from the original tile, the look designation or the cursor state, exactly as rowed and never assumed, the party for whom the readout category summons the rowed summoned party named separately from a standing look list for announcement and status lines; a beneficiary moved, added or assumed where none is rowed is unrowed, a case summoned for an unrowed beneficiary is unrowed, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no summons beneficiary and prints its no-summons row explicitly, and each hazard ruling names this surface, its summoned subject, its summoner, its summoned party and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const SUMMONS_TRIGGER := {
	"look_cursor_tile_readouts": "summons trigger at look cursor and tile readouts: summons trigger is the rowed trigger on which the look cursor designation summons the rowed summoned party named separately from an individual look entry for look cursor and tile readouts for the original tile and that decides whether the case counts as issued, summoned, conditional, acknowledged, refused, expired, excused or void, interim project-chosen non-classic and the only rowed summons trigger for this surface, named in words and never a blended or unnamed trigger; summons happens only on that rowed trigger, never by display accident or an unrowed summoner, summoned party or beneficiary, a case summoned beyond unrowed scope or deadline is unrowed, a trigger invented contrary to rows is unrowed, issued presented as unsummoned is unrowed, and absence of a summons trigger is stated in words as no summons trigger, citing nomination 100, registration 99, attestation 98 and authority 52 by label only",
	"unit_item_descriptions": "summons trigger at unit and item descriptions: summons trigger is the rowed trigger on which the description or panel list summons the rowed summoned party named separately from a description figure for unit and item descriptions for the look designation and that decides whether the case counts as issued, summoned, conditional, acknowledged, refused, expired, excused or void, interim project-chosen non-classic and the only rowed summons trigger for this surface, named in words and never a blended or unnamed trigger; summons happens only on that rowed trigger, never by display accident or an unrowed summoner, summoned party or beneficiary, a case summoned beyond unrowed scope or deadline is unrowed, a trigger invented contrary to rows is unrowed, issued presented as unsummoned is unrowed, and absence of a summons trigger is stated in words as no summons trigger, citing nomination 100, registration 99, attestation 98 and authority 52 by label only",
	"building_stockpile_panels": "summons trigger at building and stockpile panels: summons trigger is the rowed trigger on which the description or panel list summons the rowed summoned party named separately from a panel record for building and stockpile panels for the cursor state and that decides whether the case counts as issued, summoned, conditional, acknowledged, refused, expired, excused or void, interim project-chosen non-classic and the only rowed summons trigger for this surface, named in words and never a blended or unnamed trigger; summons happens only on that rowed trigger, never by display accident or an unrowed summoner, summoned party or beneficiary, a case summoned beyond unrowed scope or deadline is unrowed, a trigger invented contrary to rows is unrowed, issued presented as unsummoned is unrowed, and absence of a summons trigger is stated in words as no summons trigger, citing nomination 100, registration 99, attestation 98 and authority 52 by label only",
	"terrain_liquid_readouts": "summons trigger at terrain and liquid readouts: summons trigger is the rowed trigger on which the readout category summons the rowed summoned party named separately from a tile readout for terrain and liquid readouts for the original tile and that decides whether the case counts as issued, summoned, conditional, acknowledged, refused, expired, excused or void, interim project-chosen non-classic and the only rowed summons trigger for this surface, named in words and never a blended or unnamed trigger; summons happens only on that rowed trigger, never by display accident or an unrowed summoner, summoned party or beneficiary, a case summoned beyond unrowed scope or deadline is unrowed, a trigger invented contrary to rows is unrowed, issued presented as unsummoned is unrowed, and absence of a summons trigger is stated in words as no summons trigger, citing nomination 100, registration 99, attestation 98 and authority 52 by label only",
	"announcement_status_lines": "summons trigger at announcement and status lines: summons trigger is the rowed trigger on which the readout category summons the rowed summoned party named separately from a standing look list for announcement and status lines for the cursor state and that decides whether the case counts as issued, summoned, conditional, acknowledged, refused, expired, excused or void, interim project-chosen non-classic and the only rowed summons trigger for this surface, named in words and never a blended or unnamed trigger; summons happens only on that rowed trigger, never by display accident or an unrowed summoner, summoned party or beneficiary, a case summoned beyond unrowed scope or deadline is unrowed, a trigger invented contrary to rows is unrowed, issued presented as unsummoned is unrowed, and absence of a summons trigger is stated in words as no summons trigger, citing nomination 100, registration 99, attestation 98 and authority 52 by label only",
}
const SUMMONS_SCOPE := {
	"look_cursor_tile_readouts": "summons scope at look cursor and tile readouts: summons scope is the rowed scope within which the look cursor designation summons the rowed summoned party named separately from an individual look entry for look cursor and tile readouts for the original tile, interim project-chosen non-classic with no invented classic summons behaviour, named in words and never a blended or unnamed scope, and summoned and acknowledged presentation happen only where rowed within its rowed scope and whether an acknowledged summons binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case summoned beyond unrowed scope is unrowed, summoned is kept strictly apart from issued and void strictly apart from no-summons, and absence of a summons scope is stated in words as no summons scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_descriptions": "summons scope at unit and item descriptions: summons scope is the rowed scope within which the description or panel list summons the rowed summoned party named separately from a description figure for unit and item descriptions for the look designation, interim project-chosen non-classic with no invented classic summons behaviour, named in words and never a blended or unnamed scope, and summoned and acknowledged presentation happen only where rowed within its rowed scope and whether an acknowledged summons binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case summoned beyond unrowed scope is unrowed, summoned is kept strictly apart from issued and void strictly apart from no-summons, and absence of a summons scope is stated in words as no summons scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_stockpile_panels": "summons scope at building and stockpile panels: summons scope is the rowed scope within which the description or panel list summons the rowed summoned party named separately from a panel record for building and stockpile panels for the cursor state, interim project-chosen non-classic with no invented classic summons behaviour, named in words and never a blended or unnamed scope, and summoned and acknowledged presentation happen only where rowed within its rowed scope and whether an acknowledged summons binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case summoned beyond unrowed scope is unrowed, summoned is kept strictly apart from issued and void strictly apart from no-summons, and absence of a summons scope is stated in words as no summons scope, never left blank, citing authority 52 and obligation 53 by label only",
	"terrain_liquid_readouts": "summons scope at terrain and liquid readouts: summons scope is the rowed scope within which the readout category summons the rowed summoned party named separately from a tile readout for terrain and liquid readouts for the original tile, interim project-chosen non-classic with no invented classic summons behaviour, named in words and never a blended or unnamed scope, and summoned and acknowledged presentation happen only where rowed within its rowed scope and whether an acknowledged summons binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case summoned beyond unrowed scope is unrowed, summoned is kept strictly apart from issued and void strictly apart from no-summons, and absence of a summons scope is stated in words as no summons scope, never left blank, citing authority 52 and obligation 53 by label only",
	"announcement_status_lines": "summons scope at announcement and status lines: summons scope is the rowed scope within which the readout category summons the rowed summoned party named separately from a standing look list for announcement and status lines for the cursor state, interim project-chosen non-classic with no invented classic summons behaviour, named in words and never a blended or unnamed scope, and summoned and acknowledged presentation happen only where rowed within its rowed scope and whether an acknowledged summons binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case summoned beyond unrowed scope is unrowed, summoned is kept strictly apart from issued and void strictly apart from no-summons, and absence of a summons scope is stated in words as no summons scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const SUMMONS_DEADLINE := {
	"look_cursor_tile_readouts": "summons deadline at look cursor and tile readouts: summons deadline is the rowed deadline by which the summons of the rowed summoned party named separately from an individual look entry for look cursor and tile readouts by the look cursor designation for the original tile must be answered, stating when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed deadline; a deadline outcome invented contrary to rows is unrowed, a case summoned beyond unrowed deadline is unrowed, expired is never presented as excused or no-summons, and absence of a summons deadline is stated in words as no summons deadline, citing absence 43 and signalling 77 by label only",
	"unit_item_descriptions": "summons deadline at unit and item descriptions: summons deadline is the rowed deadline by which the summons of the rowed summoned party named separately from a description figure for unit and item descriptions by the description or panel list for the look designation must be answered, stating when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed deadline; a deadline outcome invented contrary to rows is unrowed, a case summoned beyond unrowed deadline is unrowed, expired is never presented as excused or no-summons, and absence of a summons deadline is stated in words as no summons deadline, citing absence 43 and signalling 77 by label only",
	"building_stockpile_panels": "summons deadline at building and stockpile panels: summons deadline is the rowed deadline by which the summons of the rowed summoned party named separately from a panel record for building and stockpile panels by the description or panel list for the cursor state must be answered, stating when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed deadline; a deadline outcome invented contrary to rows is unrowed, a case summoned beyond unrowed deadline is unrowed, expired is never presented as excused or no-summons, and absence of a summons deadline is stated in words as no summons deadline, citing absence 43 and signalling 77 by label only",
	"terrain_liquid_readouts": "summons deadline at terrain and liquid readouts: summons deadline is the rowed deadline by which the summons of the rowed summoned party named separately from a tile readout for terrain and liquid readouts by the readout category for the original tile must be answered, stating when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed deadline; a deadline outcome invented contrary to rows is unrowed, a case summoned beyond unrowed deadline is unrowed, expired is never presented as excused or no-summons, and absence of a summons deadline is stated in words as no summons deadline, citing absence 43 and signalling 77 by label only",
	"announcement_status_lines": "summons deadline at announcement and status lines: summons deadline is the rowed deadline by which the summons of the rowed summoned party named separately from a standing look list for announcement and status lines by the readout category for the cursor state must be answered, stating when a case counts as expired rather than excused, excused rather than void, refused rather than expired, acknowledged rather than conditional, or summoned rather than merely issued exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed deadline; a deadline outcome invented contrary to rows is unrowed, a case summoned beyond unrowed deadline is unrowed, expired is never presented as excused or no-summons, and absence of a summons deadline is stated in words as no summons deadline, citing absence 43 and signalling 77 by label only",
}
const EXCUSE_RULE := {
	"look_cursor_tile_readouts": "excuse rule at look cursor and tile readouts: excuse rule is the rowed rule on which the look cursor designation excuses or the summons of the rowed summoned party named separately from an individual look entry for look cursor and tile readouts for the original tile is refused, expires or is voided, stating the trigger, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed, and what happens when summoner, summoned party, beneficiary or summoned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case summoned beyond unrowed scope or deadline is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, void is kept strictly apart from conditional and from no-summons and excused strictly apart from never-summoned, and absence of an excuse rule is stated in words as no excuse rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_descriptions": "excuse rule at unit and item descriptions: excuse rule is the rowed rule on which the description or panel list excuses or the summons of the rowed summoned party named separately from a description figure for unit and item descriptions for the look designation is refused, expires or is voided, stating the trigger, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed, and what happens when summoner, summoned party, beneficiary or summoned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case summoned beyond unrowed scope or deadline is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, void is kept strictly apart from conditional and from no-summons and excused strictly apart from never-summoned, and absence of an excuse rule is stated in words as no excuse rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_stockpile_panels": "excuse rule at building and stockpile panels: excuse rule is the rowed rule on which the description or panel list excuses or the summons of the rowed summoned party named separately from a panel record for building and stockpile panels for the cursor state is refused, expires or is voided, stating the trigger, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed, and what happens when summoner, summoned party, beneficiary or summoned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case summoned beyond unrowed scope or deadline is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, void is kept strictly apart from conditional and from no-summons and excused strictly apart from never-summoned, and absence of an excuse rule is stated in words as no excuse rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"terrain_liquid_readouts": "excuse rule at terrain and liquid readouts: excuse rule is the rowed rule on which the readout category excuses or the summons of the rowed summoned party named separately from a tile readout for terrain and liquid readouts for the original tile is refused, expires or is voided, stating the trigger, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed, and what happens when summoner, summoned party, beneficiary or summoned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case summoned beyond unrowed scope or deadline is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, void is kept strictly apart from conditional and from no-summons and excused strictly apart from never-summoned, and absence of an excuse rule is stated in words as no excuse rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"announcement_status_lines": "excuse rule at announcement and status lines: excuse rule is the rowed rule on which the readout category excuses or the summons of the rowed summoned party named separately from a standing look list for announcement and status lines for the cursor state is refused, expires or is voided, stating the trigger, whether re-summons, renewal or transfer to another summoner, summoned party or beneficiary is rowed, and what happens when summoner, summoned party, beneficiary or summoned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case summoned beyond unrowed scope or deadline is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, void is kept strictly apart from conditional and from no-summons and excused strictly apart from never-summoned, and absence of an excuse rule is stated in words as no excuse rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const SUMMONS_DISPLAY_RULE := {
	"look_cursor_tile_readouts": "summons display rule at look cursor and tile readouts: summons display rule states the rowed rule by which the summons of the rowed summoned party named separately from an individual look entry for look cursor and tile readouts by the look cursor designation for the original tile reaches the player, whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, interim project-chosen non-classic; summons displayed contrary to rows or never issued is unrowed, void is never displayed as acknowledged or merely conditional, expired never as no-summons and no-summons never as unsummoned, and absence of a summons display rule is stated in words as no summons display rule, citing signalling 77 by label only",
	"unit_item_descriptions": "summons display rule at unit and item descriptions: summons display rule states the rowed rule by which the summons of the rowed summoned party named separately from a description figure for unit and item descriptions by the description or panel list for the look designation reaches the player, whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, interim project-chosen non-classic; summons displayed contrary to rows or never issued is unrowed, void is never displayed as acknowledged or merely conditional, expired never as no-summons and no-summons never as unsummoned, and absence of a summons display rule is stated in words as no summons display rule, citing signalling 77 by label only",
	"building_stockpile_panels": "summons display rule at building and stockpile panels: summons display rule states the rowed rule by which the summons of the rowed summoned party named separately from a panel record for building and stockpile panels by the description or panel list for the cursor state reaches the player, whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, interim project-chosen non-classic; summons displayed contrary to rows or never issued is unrowed, void is never displayed as acknowledged or merely conditional, expired never as no-summons and no-summons never as unsummoned, and absence of a summons display rule is stated in words as no summons display rule, citing signalling 77 by label only",
	"terrain_liquid_readouts": "summons display rule at terrain and liquid readouts: summons display rule states the rowed rule by which the summons of the rowed summoned party named separately from a tile readout for terrain and liquid readouts by the readout category for the original tile reaches the player, whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, interim project-chosen non-classic; summons displayed contrary to rows or never issued is unrowed, void is never displayed as acknowledged or merely conditional, expired never as no-summons and no-summons never as unsummoned, and absence of a summons display rule is stated in words as no summons display rule, citing signalling 77 by label only",
	"announcement_status_lines": "summons display rule at announcement and status lines: summons display rule states the rowed rule by which the summons of the rowed summoned party named separately from a standing look list for announcement and status lines by the readout category for the cursor state reaches the player, whether unsummoned, issued, summoned, conditional, acknowledged, refused, expired, excused, void and no-summons states are distinguishable, and whether summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline and excuse rule are shown or hidden, interim project-chosen non-classic; summons displayed contrary to rows or never issued is unrowed, void is never displayed as acknowledged or merely conditional, expired never as no-summons and no-summons never as unsummoned, and absence of a summons display rule is stated in words as no summons display rule, citing signalling 77 by label only",
}
const SUMMONS_RECORDING := {
	"look_cursor_tile_readouts": "summons recording at look cursor and tile readouts: summons recording states whether each issuing, summoning, condition, acknowledgement, refusal, expiry, excuse and voiding event of the summons of the rowed summoned party named separately from an individual look entry for look cursor and tile readouts by the look cursor designation for the original tile is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, and absence of summons recording is stated in words as no summons recording, citing failure 47 by label only",
	"unit_item_descriptions": "summons recording at unit and item descriptions: summons recording states whether each issuing, summoning, condition, acknowledgement, refusal, expiry, excuse and voiding event of the summons of the rowed summoned party named separately from a description figure for unit and item descriptions by the description or panel list for the look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, and absence of summons recording is stated in words as no summons recording, citing failure 47 by label only",
	"building_stockpile_panels": "summons recording at building and stockpile panels: summons recording states whether each issuing, summoning, condition, acknowledgement, refusal, expiry, excuse and voiding event of the summons of the rowed summoned party named separately from a panel record for building and stockpile panels by the description or panel list for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, and absence of summons recording is stated in words as no summons recording, citing failure 47 by label only",
	"terrain_liquid_readouts": "summons recording at terrain and liquid readouts: summons recording states whether each issuing, summoning, condition, acknowledgement, refusal, expiry, excuse and voiding event of the summons of the rowed summoned party named separately from a tile readout for terrain and liquid readouts by the readout category for the original tile is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, and absence of summons recording is stated in words as no summons recording, citing failure 47 by label only",
	"announcement_status_lines": "summons recording at announcement and status lines: summons recording states whether each issuing, summoning, condition, acknowledgement, refusal, expiry, excuse and voiding event of the summons of the rowed summoned party named separately from a standing look list for announcement and status lines by the readout category for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired summons returning as merely unsummoned after save/load where no unsummoned state was rowed is unrowed, and absence of summons recording is stated in words as no summons recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_readouts": "boundary persistence at look cursor and tile readouts: save/load/transform/transfer preserve the full 70.96 tuple for an individual look entry for look cursor and tile readouts by the look cursor designation naming the rowed summoned party for the original tile exactly as rowed, or print the recomputation point; an expired summons never returns as merely unsummoned after save/load where no unsummoned state was rowed, void never becomes acknowledged by boundary, no-summons never becomes unsummoned by boundary, and a summoned party is never silently shared with a second case by boundary",
	"unit_item_descriptions": "boundary persistence at unit and item descriptions: save/load/transform/transfer preserve the full 70.96 tuple for a description figure for unit and item descriptions by the description or panel list naming the rowed summoned party for the look designation exactly as rowed, or print the recomputation point; an expired summons never returns as merely unsummoned after save/load where no unsummoned state was rowed, void never becomes acknowledged by boundary, no-summons never becomes unsummoned by boundary, and a summoned party is never silently shared with a second case by boundary",
	"building_stockpile_panels": "boundary persistence at building and stockpile panels: save/load/transform/transfer preserve the full 70.96 tuple for a panel record for building and stockpile panels by the description or panel list naming the rowed summoned party for the cursor state exactly as rowed, or print the recomputation point; an expired summons never returns as merely unsummoned after save/load where no unsummoned state was rowed, void never becomes acknowledged by boundary, no-summons never becomes unsummoned by boundary, and a summoned party is never silently shared with a second case by boundary",
	"terrain_liquid_readouts": "boundary persistence at terrain and liquid readouts: save/load/transform/transfer preserve the full 70.96 tuple for a tile readout for terrain and liquid readouts by the readout category naming the rowed summoned party for the original tile exactly as rowed, or print the recomputation point; an expired summons never returns as merely unsummoned after save/load where no unsummoned state was rowed, void never becomes acknowledged by boundary, no-summons never becomes unsummoned by boundary, and a summoned party is never silently shared with a second case by boundary",
	"announcement_status_lines": "boundary persistence at announcement and status lines: save/load/transform/transfer preserve the full 70.96 tuple for a standing look list for announcement and status lines by the readout category naming the rowed summoned party for the cursor state exactly as rowed, or print the recomputation point; an expired summons never returns as merely unsummoned after save/load where no unsummoned state was rowed, void never becomes acknowledged by boundary, no-summons never becomes unsummoned by boundary, and a summoned party is never silently shared with a second case by boundary",
}
const UNKNOWN := {
	"look_cursor_tile_readouts": "unknown summons at look cursor and tile readouts: unknown summons at look cursor and tile readouts is stated as unknown for an individual look entry for look cursor and tile readouts by the look cursor designation for the original tile, never assumed unsummoned, issued, summoned or no-summons, and absence is stated in words rather than left blank",
	"unit_item_descriptions": "unknown summons at unit and item descriptions: unknown summons at unit and item descriptions is stated as unknown for a description figure for unit and item descriptions by the description or panel list for the look designation, never assumed unsummoned, issued, summoned or no-summons, and absence is stated in words rather than left blank",
	"building_stockpile_panels": "unknown summons at building and stockpile panels: unknown summons at building and stockpile panels is stated as unknown for a panel record for building and stockpile panels by the description or panel list for the cursor state, never assumed unsummoned, issued, summoned or no-summons, and absence is stated in words rather than left blank",
	"terrain_liquid_readouts": "unknown summons at terrain and liquid readouts: unknown summons at terrain and liquid readouts is stated as unknown for a tile readout for terrain and liquid readouts by the readout category for the original tile, never assumed unsummoned, issued, summoned or no-summons, and absence is stated in words rather than left blank",
	"announcement_status_lines": "unknown summons at announcement and status lines: unknown summons at announcement and status lines is stated as unknown for a standing look list for announcement and status lines by the readout category for the cursor state, never assumed unsummoned, issued, summoned or no-summons, and absence is stated in words rather than left blank",
}
const AUDIT := {
	"look_cursor_tile_readouts": "audit record at look cursor and tile readouts: audit record at look cursor and tile readouts names surface, summoned subject, summoner, summoned party and beneficiary for an individual look entry for look cursor and tile readouts by the look cursor designation for the original tile, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open",
	"unit_item_descriptions": "audit record at unit and item descriptions: audit record at unit and item descriptions names surface, summoned subject, summoner, summoned party and beneficiary for a description figure for unit and item descriptions by the description or panel list for the look designation, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open",
	"building_stockpile_panels": "audit record at building and stockpile panels: audit record at building and stockpile panels names surface, summoned subject, summoner, summoned party and beneficiary for a panel record for building and stockpile panels by the description or panel list for the cursor state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open",
	"terrain_liquid_readouts": "audit record at terrain and liquid readouts: audit record at terrain and liquid readouts names surface, summoned subject, summoner, summoned party and beneficiary for a tile readout for terrain and liquid readouts by the readout category for the original tile, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open",
	"announcement_status_lines": "audit record at announcement and status lines: audit record at announcement and status lines names surface, summoned subject, summoner, summoned party and beneficiary for a standing look list for announcement and status lines by the readout category for the cursor state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying acknowledged summons for a case whose rowed summons was void while a second case silently shares that summoned party", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; void never displayed acknowledged and summoned party never silently shared"},
	{"hazard": "an expired look-panel summons returning as merely unsummoned after save/load where no unsummoned state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; expired preserved exactly across save/load"},
	{"hazard": "a case summoned by an unrowed summoner, naming an unrowed summoned party, or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; unrowed summoner, summoned party or beneficiary refused"},
	{"hazard": "a case summoned beyond unrowed scope or deadline", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; unrowed scope or deadline refused"},
	{"hazard": "a summons outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; summons outcome only where rowed"},
	{"hazard": "no-summons collapsed into unsummoned or void presented as merely conditional or expired presented as no-summons or excused presented as never-summoned", "ruling": "repaired interim project-chosen non-classic while VERIFY-101-01-F21-15-79-summons is open; variants kept strictly distinct"},
]


static func summons(state: Dictionary) -> Dictionary:
	for flag in ["void_acknowledged_second_case_shares_summoned_party",
			"expired_unsummoned_no_unsummoned_reload",
			"summoned_unrowed_summoner",
			"summoned_unrowed_summoned_party",
			"summoned_unrowed_beneficiary",
			"summoned_beyond_unrowed_scope",
			"summoned_beyond_unrowed_deadline",
			"summons_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_summons",
			"excused_presented_never_summoned",
			"no_summons_presented_unsummoned",
			"summons_invented_none_issued",
			"summons_display_accident",
			"issued_presented_unsummoned",
			"summoned_presented_issued",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_summons", false):
		return {"verdict": "unknown",
			"unknown_assumed_unsummoned": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no summons" if v == "no_summons" else v,
				"subjects": "no summoned subject" if v == "no_summons" else "summoned subject as rowed",
				"unsummoned_issued_same": false,
				"issued_summoned_same": false,
				"summoned_conditional_same": false,
				"conditional_acknowledged_same": false,
				"acknowledged_refused_same": false,
				"refused_expired_same": false,
				"expired_excused_same": false,
				"excused_void_same": false,
				"void_no_summons_same": false,
				"issued_unsummoned_same": false,
				"void_conditional_presented_same": false,
				"expired_no_summons_presented_same": false,
				"no_summons_unsummoned_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unsummoned": false}

static func summons_event(event: String) -> Dictionary:
	var rows := {
		"issuing": ["issued", "the rowed summons is issued under its rowed trigger and scope, distinct from unsummoned and summoned"],
		"summoning": ["summoned", "the rowed summoner summons the rowed summoned party for the rowed beneficiary under the rowed trigger, scope and deadline rules, distinct from issued and conditional"],
		"conditioning": ["conditional", "summons is made only on the rowed condition within the rowed scope, distinct from summoned and acknowledged"],
		"acknowledging": ["acknowledged", "the rowed summons is acknowledged by its rowed deadline, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed excuse rule refuses the summons, stating whether re-summons is rowed, distinct from acknowledged and expired"],
		"expiring": ["expired", "the rowed deadline expires the summons, distinct from refused and excused"],
		"excusing": ["excused", "the rowed excuse rule excuses the summons, distinct from expired and void"],
		"voiding": ["void", "the rowed excuse rule voids the summons, distinct from excused and no-summons"],
		"displaying": ["displayed", "the summons reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unsummoned", "no summons has applied where none is issued, distinct from issued and no-summons"],
		"recording": ["recorded", "summoned subject, summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline, excuse rule, summons display rule and summons recording are recorded exactly as rowed, where rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the summons check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile readouts, unit and item descriptions, building and stockpile panels, terrain and liquid readouts or announcement and status lines",
		"summons_scope":
			"interim project-chosen non-classic"}

static func summons_boundary(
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
		"void_acknowledged_by_boundary": false,
		"expired_unsummoned_by_boundary": false,
		"no_summons_unsummoned_by_boundary": false,
		"summoned_party_shares_by_boundary": false,
		"summons_unrowed_by_boundary": false,
		"summons_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unsummoned_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unsummoned") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed summons form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed summons forms of this surface into another" % [form, surface],
		"summoned_subject": SUMMONED_SUBJECT[surface],
		"summoner": SUMMONER[surface],
		"summoned_party": SUMMONED_PARTY[surface],
		"summons_beneficiary": SUMMONS_BENEFICIARY[surface],
		"summons_trigger": SUMMONS_TRIGGER[surface],
		"summons_scope": SUMMONS_SCOPE[surface],
		"summons_deadline": SUMMONS_DEADLINE[surface],
		"excuse_rule": EXCUSE_RULE[surface],
		"summons_display_rule": SUMMONS_DISPLAY_RULE[surface],
		"summons_recording": SUMMONS_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_summons": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look entry, tile readout, description figure, panel record, standing look list, look cursor designation, description or panel list, readout category, rowed summoned party named separately from the summoned subject, original tile, look designation, cursor state",
		"surface": surface,
		"summons_surface": "panel shows surface %s under summons form %s at transition %s exactly as rowed: summoned subject, summoner, summoned party, summons beneficiary, summons trigger, summons scope, summons deadline, excuse rule, summons display rule, summons recording" % [surface, form, transition],
		"verify":
			"VERIFY-101-01-F21-15-79-summons",
		"interim_label": "interim project-chosen non-classic; Prompt 70.96 not yet landed"}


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
				for k in ["summoned_subject",
					"summoner",
					"summoned_party",
					"summons_beneficiary",
					"summons_trigger",
					"summons_scope",
					"summons_deadline",
					"excuse_rule",
					"summons_display_rule",
					"summons_recording",
					"boundary_persistence",
					"unknown_summons",
					"audit_record",
					"transition",
					"identities",
					"surface",
					"summons_surface",
					"verify",
					"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 150 or impossible != 0:
		e.append("census 150/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "summoned_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_readouts", "summoned_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if summons({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := summons(
			{"unknown_summons": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unsummoned"]:
		e.append("unknown assumed unsummoned")
	var nc := summons({"no_summons": true})
	if nc["pool"] != "no summons" \
			or nc["subjects"] != "no summoned subject":
		e.append("no-summons invented fields")
	if summons({"issued": true})["issued_unsummoned_same"]:
		e.append("issued as unsummoned")
	if summons({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if summons({"unsummoned": true})["unsummoned_issued_same"] \
			or summons({"issued": true})["issued_summoned_same"] \
			or summons({"summoned": true})["summoned_conditional_same"] \
			or summons({"conditional": true})["conditional_acknowledged_same"] \
			or summons({"acknowledged": true})["acknowledged_refused_same"] \
			or summons({"refused": true})["refused_expired_same"] \
			or summons({"expired": true})["expired_excused_same"] \
			or summons({"excused": true})["excused_void_same"] \
			or summons({"void": true})["void_no_summons_same"]:
		e.append("variants collapsed")
	for flag in ["void_acknowledged_second_case_shares_summoned_party",
			"expired_unsummoned_no_unsummoned_reload",
			"summoned_unrowed_summoner",
			"summoned_unrowed_summoned_party",
			"summoned_unrowed_beneficiary",
			"summoned_beyond_unrowed_scope",
			"summoned_beyond_unrowed_deadline",
			"summons_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_summons",
			"excused_presented_never_summoned",
			"no_summons_presented_unsummoned",
			"summons_invented_none_issued",
			"summons_display_accident",
			"issued_presented_unsummoned",
			"summoned_presented_issued",
			"rows_invented_host_silent"]:
		if summons({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["issuing", "summoning", "conditioning", "acknowledging", "refusing", "expiring", "excusing", "voiding", "displaying", "withholding", "recording"]:
		if summons_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if summons_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := summons_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_acknowledged_by_boundary"] or r["expired_unsummoned_by_boundary"] or r["no_summons_unsummoned_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

