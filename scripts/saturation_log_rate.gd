class_name SaturationLogRate
extends RefCounted
## Prompt 14.24 sole owner: saturation-log rate and
## table completeness (extends 14.10). Cites 14.10
## counter widths/saturation table/limit behaviours,
## 28.13 log flood bounds/rotation, 20.14 ID-space
## exhaustion, 6.14 fixture; none restated, no rival
## saturation table, logging register or limit
## behaviour, no private saturation log. No live
## consumers rewired, no screen changed.
## Genuine evidence first: zero errorlog/gamelog/
## saturat/coalesc/overflow tokens in genuine
## 0.47.05 interface, d_init, init and announcements
## text (grep verified, 0 hits all four); genuine
## install ships errorlog.txt and gamelog.txt.
## Spec-pinned classic behaviour: errorlog_string/
## gamelog_string uncoalesced, uncapped append-per-
## call (g_src/basics.cpp:77-107), no classic log
## rotation or flood bound. Classic numeric widths
## and per-quantity saturation behaviour unevidenced;
## any coalescing, interval or rotation rule is a
## labelled divergence from classic, never a repair
## and never candidate classic behaviour.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-190-01-F18-14-24-saturation,
## spec VRF-14.24-saturation-logging, deadline before
## 14.10 saturation consumers in final form.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-190-01-F18-14-24-saturation"
const SPEC_VERIFY := "VRF-14.24-saturation-logging"
const GENUINE := {"errorlog_file_ships_evidenced": true, "gamelog_file_ships_evidenced": true, "uncoalesced_append_per_call_evidenced": true, "uncapped_logging_evidenced": true, "no_classic_rotation_evidenced": true, "no_classic_flood_bound_evidenced": true, "numeric_widths_evidenced": false, "per_quantity_saturation_evidenced": false, "coalescing_classic_evidenced": false, "interval_logging_classic_evidenced": false, "rotation_classic_evidenced": false, "id_exhaustion_behaviour_evidenced": false}
const SURFACES := ["errorlog_hold_rows", "gamelog_saturation_lines", "untabled_quantities", "id_exhaustion_rows", "coalesced_divergence_lines"]
const FORMS := ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation"]
const REACHABLE := {
	"errorlog_hold_rows": ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation"],
	"gamelog_saturation_lines": ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation"],
	"untabled_quantities": ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation"],
	"id_exhaustion_rows": ["logging_rate_tuple", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling"],
	"coalesced_divergence_lines": ["logging_rate_tuple", "coalescing_identity", "suppressed_count_fate", "completeness_gate", "untabled_interim", "id_exhaustion_citation", "assertable_surface", "divergence_labelling", "first_event_preservation"],
}
const HAZARDS := {
	"tick_rate_flood_unruled": "repaired interim",
	"coalescing_erases_first_event": "repaired interim",
	"suppressed_count_lost": "repaired interim",
	"untabled_quantity_final_form": "repaired interim",
	"id_exhaustion_reruled_here": "repaired interim",
	"divergence_presented_classic": "repaired interim",
}
## Classic rate interim: uncoalesced append-per-call,
## one line per saturating tick, zero suppressed.
static func classic_lines(saturating_ticks: int) -> int:
	return maxi(saturating_ticks, 0)
## Divergence rate interim: one line per interval,
## first event always emitted.
static func coalesced_lines(saturating_ticks: int, interval_ticks: int) -> int:
	if saturating_ticks <= 0:
		return 0
	return int(ceil(float(saturating_ticks) / float(maxi(interval_ticks, 1))))
static func suppressed_count(saturating_ticks: int, interval_ticks: int) -> int:
	return maxi(saturating_ticks, 0) - coalesced_lines(saturating_ticks, interval_ticks)
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"logging_rate_tuple":
				behaviour = "every errorlog-and-hold row prints the full limit tuple interim, bound and width cited to 14.10, at-cap behaviour, overflow loser naming which log lines lose when logging itself is bounded, and the disambiguator where coalesced lines for different quantities could render identically, classic rate uncoalesced uncapped append-per-call, any bounded rate only under a printed divergence ruling"
			"coalescing_identity":
				behaviour = "two saturation events are the same for coalescing interim only when quantity, subject and bound direction all match, distinct quantities saturating inside one interval never merge and neither is the silent loser, coalescing itself a labelled divergence citing 28.13 flood discipline, never classic"
			"suppressed_count_fate":
				behaviour = "the suppressed count is reported interim when the interval ends, when the quantity leaves saturation and at any 28.13 rotation, the count never lost, double-written or attached to another quantity's line, classic logging having no rotation and no suppressed count"
			"completeness_gate":
				behaviour = "every quantity a consumer can saturate must have a 14.10 table row before that consumer is implemented in final form interim, the completeness check named here as the gate send, an absent quantity caught by the gate rather than discovered at runtime"
			"untabled_interim":
				behaviour = "a consumer sending with an untabled saturating quantity reports PARTIAL naming the missing row interim, the quantity holds without logging, never implementer-chosen widening, wraparound or a private saturation log"
			"id_exhaustion_citation":
				behaviour = "ID-space exhaustion cross-cited interim to 20.14 per-space width and exhaustion rows as table-adjacent entries with the same tuple form, bound width at-cap behaviour loser disambiguator, those rows never restated here and wrap-and-reuse never permitted"
			"assertable_surface":
				behaviour = "through 6.14 only, per-quantity saturation events, emitted log lines and suppressed counts for fixture ticks are exposed interim so the Check counts lines directly, no player-visible surface invented, cleanup stated, the negative assertion naming the fixture quantity and string that must not appear in the play world, gamelog, legends or records"
			"divergence_labelling":
				behaviour = "interval logging, coalescing and rotation rows carry printed divergence labels interim naming VRF-14.24-saturation-logging and citing 28.13, bounding the flood never presented as a repair of classic behaviour and never as candidate classic behaviour"
			"first_event_preservation":
				behaviour = "the first saturation event and the suppressed count are both always preserved interim under any divergence ruling, bounding the log never erases the fact saturation occurred, and under the classic ruling every event is its own line with zero suppressed"
	return {"ok": true, "classic": false, "reachable": reachable, "logging_rate_tuple": "logging rate tuple interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "coalescing_identity": "coalescing identity interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "suppressed_count_fate": "suppressed count fate interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "completeness_gate": "completeness gate interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "untabled_interim": "untabled interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "id_exhaustion_citation": "id exhaustion citation interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "assertable_surface": "assertable surface interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "divergence_labelling": "divergence labelling interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "first_event_preservation": "first event preservation interim as rowed, classic uncoalesced uncapped, bounded only printed divergence", "persistence": "persistence interim, saturation state and any divergence suppressed count survive save and load exactly once, a reload neither re-emitting the first event nor losing the count, classic log files append-only across loads", "unknown_quantity": "unknown quantity interim, unknown represented unknown, never shown as tabled, coalesced or complete, an unrowed quantity gets no invented width, bound or log rate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(tick_rate_flood_unruled: bool, coalescing_erases_first_event: bool, suppressed_count_lost: bool, untabled_quantity_final_form: bool, id_exhaustion_reruled_here: bool, divergence_presented_classic: bool) -> Dictionary:
	var flags: Array = []
	if tick_rate_flood_unruled:
		flags.append("saturation minting log lines at tick rate without a printed classic-fidelity or divergence ruling")
	if coalescing_erases_first_event:
		flags.append("coalescing erasing the first saturation event")
	if suppressed_count_lost:
		flags.append("suppressed count lost, double-written or attached to the wrong line")
	if untabled_quantity_final_form:
		flags.append("consumer implemented in final form with an untabled saturating quantity")
	if id_exhaustion_reruled_here:
		flags.append("ID exhaustion re-ruled here instead of cross-cited to 20.14")
	if divergence_presented_classic:
		flags.append("coalesced or bounded logging presented as classic instead of labelled divergence")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
