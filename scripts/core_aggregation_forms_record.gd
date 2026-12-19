extends RefCounted

## Prompt 1.35 sole owner: core aggregation forms.
## Host Prompt 1.34 cited, restated none. Template
## Prompt 70.66 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.66 and VERIFY-71-01-F15-1-35-aggregation.
## Registers 140.51/444.48 cited by label only.
## Allocation (70) and dependency (60) for shares
## and blocking, measurement (36) and granularity
## (63) for units and resolution, capacity (56)
## and selection (50) for bounds and membership,
## failure (47) and absence (43) for empty-group
## and overflow handling, provenance (48) for
## recording, cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names [EMBARK_POINTS:1504] and
## TOTAL_CIV_NUMBER/TOTAL_CIV_POPULATION in
## world_gen.txt and stockpile binds in
## interface.txt; no general aggregated subject,
## member set, aggregation kind, grouping key,
## inclusion rule, weighting, empty-group,
## overflow, rounding, disaggregation or
## aggregation recording rule is named. Those
## tokens are not generalised into a classic core
## aggregation rule. No invented classic
## aggregation behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: an embark
## total never counts a supply stack twice because
## both its container and its contents enter the
## member set (a member contained in another
## included member is refused at definition); a
## wealth average never divides by every citizen
## while the inclusion rule rows only adults (the
## included set must match the rowed inclusion
## predicate exactly, so the denominator is the
## included count, never the whole member set).
## An aggregate declared by an unrowed aggregation
## rule, a total counted without its rowed member
## set, weighting invented contrary to rows,
## empty-group presented as unaggregated,
## overflowed presented as rounded and
## no-aggregation collapsed into unaggregated are
## all refused.
## Unaggregated, aggregated, grouped, weighted,
## empty-group, overflowed, rounded,
## disaggregated and no-aggregation never
## collapse.

const VERIFY_ROW := "VERIFY-71-01-F15-1-35-aggregation"
const TEMPLATE_OWNER := "70.66"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["embark_point_and_supply_totals",
    "fortress_wealth_and_population_summaries",
    "seasonal_and_yearly_counts", "stock_totals",
    "caravan_value_sums", "status_readouts"]
const TRANSITIONS := ["aggregate", "group", "weight",
    "round", "disaggregate"]
const VARIANTS := ["unaggregated", "aggregated",
    "grouped", "weighted", "empty_group",
    "overflowed", "rounded", "disaggregated",
    "no_aggregation"]
const KINDS := ["sum", "count", "average", "maximum",
    "minimum", "concatenation", "none"]
const SUBJECT_KINDS := ["point_total", "wealth_sum",
    "population_count", "average_readout",
    "concatenated_status_line", "none"]
const MEMBER_KINDS := ["embark_items", "citizens",
    "stock_entries", "trade_goods", "seasons",
    "status_entries", "none"]
const INCLUSION_RULES := ["all_members", "adults_only",
    "included_flag_rowed", "none"]
const WEIGHTING_RULES := ["unweighted",
    "rowed_weights", "none"]
const EMPTY_HANDLINGS := ["zero", "blank", "omitted",
    "explicit_empty_marker", "none"]
const OVERFLOW_HANDLINGS := ["saturate", "wrap",
    "truncate", "refuse", "none"]
const ROUNDING_DIRECTIONS := ["floor", "ceil",
    "nearest_half_up", "truncate", "none"]
const ROUNDING_STAGES := ["per_member", "per_group",
    "presentation_only", "none"]
const DISAGGREGATION_RULES := ["restore_members",
    "recompute_from_members", "lossy_no_restore",
    "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "status_readouts/disaggregate":
        "no disaggregation of a status readout interim: a concatenated status line is presentation only and its members are not recoverable from the line, so returning it to members is refused rather than invented",
    "seasonal_and_yearly_counts/weight":
        "no weighting of seasonal and yearly counts interim: each season counts once as rowed, and a weighted season would change the calendar count it claims to report",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "aggregated subject stated (point total, wealth sum, population count, average readout or concatenated status line as rowed); absence of an aggregated subject stated in words, interim"
                var members := "member set stated (embark items, citizens, stock entries, trade goods, seasons or status entries as rowed); absence of a member set stated in words, interim"
                var kind := "aggregation kind stated (sum, count, average, maximum, minimum, concatenation or none as rowed), never blended or unnamed, interim"
                var grouping := "grouping key stated exactly, with the declared groups; absence of a grouping key stated in words, interim"
                var inclusion := "inclusion rule stated exactly; only members the rule includes count toward the aggregate, and an average divides by the included count only, interim"
                var weighting := "weighting stated: unweighted, or each member's rowed weight before it counts; absence of a weighting stated in words, weighting invented contrary to rows refused, interim"
                var empty := "empty-group handling stated (zero, blank, omitted or explicit empty marker as rowed); empty-group strictly apart from unaggregated, interim"
                var overflow := "overflow and rounding handling stated: bound, what counts as overflow rather than mere rounding, saturate/wrap/truncate/refuse, rounding precision, direction and per-member/per-group/presentation stage; overflowed strictly apart from rounded, interim"
                var disagg := "disaggregation rule stated: how the aggregate returns to members, whether member values survive aggregation and what is lost when they do not, interim"
                var recording := "aggregation recording stated: aggregate, group, weight, round, overflow and disaggregate recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unaggregated":
                    kind = "members stand unaggregated before any aggregation; unaggregated is distinct from empty-group and from no-aggregation, interim"
                elif variant == "aggregated":
                    inclusion = "the aggregate is computed on the rowed aggregation rule over exactly the rowed included member set; an unrowed rule or a total counted without its rowed member set is refused, interim"
                elif variant == "grouped":
                    grouping = "members are grouped by the rowed grouping key and each declared group aggregates its own included members; grouped is distinct from aggregated, interim"
                elif variant == "weighted":
                    weighting = "each included member counts at its rowed weight only; weighting invented contrary to rows is refused, weighted distinct from grouped, interim"
                elif variant == "empty_group":
                    empty = "a declared group with no included members prints exactly as rowed (zero, blank, omitted or explicit empty marker); empty-group presented as unaggregated is refused, interim"
                elif variant == "overflowed":
                    overflow = "the aggregate exceeds the rowed bound and is handled exactly as rowed (saturate, wrap, truncate or refuse); overflowed presented as rounded is refused, interim"
                elif variant == "rounded":
                    overflow = "the aggregate is rounded at the rowed precision, direction and stage, within its bound; rounded is distinct from overflowed, interim"
                elif variant == "disaggregated":
                    disagg = "the aggregate returns to its members as rowed, member values surviving or their loss stated; disaggregated is distinct from unaggregated and from no-aggregation, interim"
                elif variant == "no_aggregation":
                    subject = "no aggregated subject at all, stated in words; the surface prints its no-aggregation row explicitly"
                    members = "no member set, stated in words"
                    kind = "aggregation kind none, stated in words"
                    grouping = "no grouping key, stated in words"
                    inclusion = "no inclusion rule because nothing aggregates, stated in words"
                    weighting = "no weighting, stated in words"
                    empty = "no empty-group handling because there are no groups, stated in words"
                    overflow = "no overflow or rounding handling because nothing can exceed a bound, stated in words"
                    disagg = "no disaggregation rule, stated in words"
                    recording = "no aggregation record: only the no-aggregation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "aggregated_subject": subject,
                    "member_set": members,
                    "aggregation_kind": kind,
                    "grouping_key": grouping,
                    "inclusion_rule": inclusion,
                    "weighting": weighting,
                    "empty_group_handling": empty,
                    "overflow_and_rounding_handling": overflow,
                    "disaggregation_rule": disagg,
                    "aggregation_recording": recording,
                    "presentation": "unaggregated, aggregated, grouped, weighted, empty-group, overflowed, rounded, disaggregated and no-aggregation distinguishable where rowed, with member set, grouping key, inclusion rule and weighting shown or hidden behind the aggregate as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, member set, kind, grouping key, inclusion, weighting, empty-group, overflow, rounding, disaggregation and recording verbatim or print the recomputation point; empty-group never becomes unaggregated and overflowed never becomes rounded across a crossing, interim",
                    "distinction": "unaggregated/aggregated, aggregated/grouped, grouped/weighted, weighted/empty-group, empty-group/overflowed, overflowed/rounded, rounded/disaggregated, disaggregated/no-aggregation and empty-group/unaggregated distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


static func _basis_ok(text: String) -> bool:
    return _named(text) and not text.strip_edges() \
        .to_lower().contains("invented")


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        member_kind: String, members: Array,
        kind: String, aggregation_rule: String,
        grouping_key: String, declared_groups: Array,
        inclusion_rule: String,
        weighting_rule: String, weighting_basis: String,
        empty_handling: String,
        overflow_bound: int, overflow_handling: String,
        rounding_precision: int,
        rounding_direction: String,
        rounding_stage: String,
        disaggregation_rule: String,
        member_values_survive: bool,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not MEMBER_KINDS.has(member_kind):
        return {"ok": false, "reason": "unrowed member set"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed aggregation kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or member_kind != "none" \
                or not members.is_empty() \
                or inclusion_rule != "none" \
                or weighting_rule != "none" \
                or empty_handling != "none" \
                or overflow_handling != "none" \
                or disaggregation_rule != "none":
            return {"ok": false,
                "reason": "no-aggregation row carrying subject, member set, members or handling refused: absence stated, never blank, never collapsed into unaggregated"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "aggregated subject in words required, or kind none stated"}
        if member_kind == "none" or members.is_empty():
            return {"ok": false,
                "reason": "rowed member set required: a total counted without its rowed member set refused"}
        if not _basis_ok(aggregation_rule):
            return {"ok": false,
                "reason": "aggregation rule in words required: an aggregate declared by an unrowed aggregation rule refused"}
        if not INCLUSION_RULES.has(inclusion_rule) \
                or inclusion_rule == "none":
            return {"ok": false,
                "reason": "inclusion rule required"}
        if not WEIGHTING_RULES.has(weighting_rule) \
                or weighting_rule == "none":
            return {"ok": false,
                "reason": "weighting rule required, or its absence stated as kind none"}
        if weighting_rule == "rowed_weights" \
                and not _basis_ok(weighting_basis):
            return {"ok": false,
                "reason": "rowed weighting basis in words required: weighting invented contrary to rows refused"}
        if not EMPTY_HANDLINGS.has(empty_handling) \
                or empty_handling == "none":
            return {"ok": false,
                "reason": "empty-group handling required"}
        if overflow_bound < 0:
            return {"ok": false,
                "reason": "negative overflow bound refused"}
        if overflow_bound > 0 and (
                not OVERFLOW_HANDLINGS.has(overflow_handling)
                or overflow_handling == "none"):
            return {"ok": false,
                "reason": "overflow handling required with a bound"}
        if rounding_precision < 0 \
                or not ROUNDING_DIRECTIONS.has(rounding_direction) \
                or not ROUNDING_STAGES.has(rounding_stage):
            return {"ok": false,
                "reason": "rounding precision, direction and stage required as rowed"}
        if (rounding_direction == "none") \
                != (rounding_stage == "none"):
            return {"ok": false,
                "reason": "rounding direction and stage rowed together or both none"}
        if not DISAGGREGATION_RULES.has(disaggregation_rule) \
                or disaggregation_rule == "none":
            return {"ok": false,
                "reason": "disaggregation rule required"}
        if disaggregation_rule == "restore_members" \
                and not member_values_survive:
            return {"ok": false,
                "reason": "restore-members disaggregation with member values not surviving refused"}
        var seen := {}
        for m in members:
            var mid := String(m.get("id", ""))
            if not _named(mid) or seen.has(mid):
                return {"ok": false,
                    "reason": "unnamed or duplicate member refused"}
            seen[mid] = m
        for m in members:
            var mid := String(m.get("id", ""))
            var included := bool(m.get("included", false))
            # Hazard 2: included set must match the
            # rowed inclusion predicate exactly.
            match inclusion_rule:
                "all_members":
                    if not included:
                        return {"ok": false,
                            "reason": "hazard refused: member excluded contrary to the all-members inclusion rule"}
                "adults_only":
                    if included != bool(m.get("adult", false)):
                        return {"ok": false,
                            "reason": "hazard refused: included set does not match the adults-only inclusion rule, so an average would divide by the wrong members"}
            # Hazard 1: container and contents both
            # included would count a stack twice.
            var container := String(m.get("contained_in", ""))
            if included and container != "" \
                    and seen.has(container) \
                    and bool(seen[container].get("included", false)):
                return {"ok": false,
                    "reason": "hazard refused: container and its contents both enter the member set, counting the stack twice"}
            var weight := float(m.get("weight", 1.0))
            if weighting_rule == "unweighted" \
                    and weight != 1.0:
                return {"ok": false,
                    "reason": "weighting invented contrary to rows refused: unweighted row carrying a weight"}
            if weighting_rule == "rowed_weights" \
                    and weight <= 0.0:
                return {"ok": false,
                    "reason": "non-positive rowed weight refused"}
            if _named(grouping_key) \
                    and not declared_groups.has(
                        String(m.get("group", ""))):
                return {"ok": false,
                    "reason": "member group outside the declared groups refused"}
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "member_kind": member_kind,
        "members": members.duplicate(true),
        "kind": kind,
        "aggregation_rule": aggregation_rule,
        "grouping_key": grouping_key,
        "declared_groups": declared_groups.duplicate(),
        "inclusion_rule": inclusion_rule,
        "weighting_rule": weighting_rule,
        "weighting_basis": weighting_basis,
        "empty_handling": empty_handling,
        "overflow_bound": overflow_bound,
        "overflow_handling": overflow_handling,
        "rounding_precision": rounding_precision,
        "rounding_direction": rounding_direction,
        "rounding_stage": rounding_stage,
        "disaggregation_rule": disaggregation_rule,
        "member_values_survive": member_values_survive,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "variant": "no_aggregation" if kind == "none" \
            else "unaggregated",
        "value": 0.0, "text_value": "",
        "included_ids": [], "group_values": {},
        "empty_groups": [], "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func _included(rec: Dictionary) -> Array:
    var out: Array = []
    for m in rec["members"]:
        if bool(m.get("included", false)):
            out.append(m)
    return out


func _compute(rec: Dictionary, members: Array,
        weighted: bool) -> Dictionary:
    var kind := String(rec["kind"])
    if kind == "concatenation":
        var parts: Array = []
        for m in members:
            parts.append(String(m.get("text",
                String(m.get("id", "")))))
        return {"value": 0.0,
            "text": " ".join(PackedStringArray(parts))}
    if members.is_empty():
        return {"value": 0.0, "text": "", "empty": true}
    var total := 0.0
    var weight_sum := 0.0
    var best := 0.0
    var first := true
    for m in members:
        var v := float(m.get("value", 0))
        var w := float(m.get("weight", 1.0)) \
            if weighted else 1.0
        total += v * w
        weight_sum += w
        if first or (kind == "maximum" and v > best) \
                or (kind == "minimum" and v < best):
            best = v
            first = false
    match kind:
        "sum":
            return {"value": total, "text": ""}
        "count":
            return {"value": float(members.size()),
                "text": ""}
        "average":
            # Denominator is the included weight or
            # included count only, never the whole
            # member set.
            return {"value": total / weight_sum,
                "text": ""}
        "maximum", "minimum":
            return {"value": best, "text": ""}
    return {"value": 0.0, "text": ""}


func _apply_overflow(rec: Dictionary,
        value: float) -> Dictionary:
    var bound := int(rec["overflow_bound"])
    if bound <= 0 or absf(value) <= float(bound):
        return {"ok": true, "value": value,
            "overflowed": false}
    match String(rec["overflow_handling"]):
        "refuse":
            return {"ok": false,
                "reason": "overflow refused as rowed: aggregate exceeds its bound"}
        "saturate":
            return {"ok": true,
                "value": float(bound) * signf(value),
                "overflowed": true}
        "wrap":
            var span := float(bound) * 2.0 + 1.0
            var wrapped := fmod(value + float(bound),
                span)
            if wrapped < 0.0:
                wrapped += span
            return {"ok": true,
                "value": wrapped - float(bound),
                "overflowed": true}
        "truncate":
            return {"ok": true,
                "value": float(int(value)
                    % (bound + 1)),
                "overflowed": true}
    return {"ok": false,
        "reason": "overflow with no rowed handling refused"}


func aggregate(rid: String, rule: String,
        member_ids: Array) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-aggregation cannot aggregate: never collapsed into unaggregated"}
    if rec["variant"] != "unaggregated":
        return {"ok": false,
            "reason": "already aggregated: grouping, weighting, rounding and disaggregation are their own transitions"}
    if rule != String(rec["aggregation_rule"]):
        return {"ok": false,
            "reason": "aggregate declared by an unrowed aggregation rule refused"}
    var included := _included(rec)
    var rowed_ids: Array = []
    for m in included:
        rowed_ids.append(String(m.get("id", "")))
    var given := member_ids.duplicate()
    given.sort()
    var sorted_rowed := rowed_ids.duplicate()
    sorted_rowed.sort()
    if given != sorted_rowed:
        return {"ok": false,
            "reason": "total counted without its rowed member set refused"}
    var computed := _compute(rec, included, false)
    var over := _apply_overflow(rec,
        float(computed["value"]))
    if not over["ok"]:
        return over
    rec["value"] = over["value"]
    rec["text_value"] = String(computed["text"])
    rec["included_ids"] = rowed_ids
    rec["variant"] = "overflowed" \
        if bool(over["overflowed"]) else "aggregated"
    rec["events"].append("aggregate:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "value": rec["value"],
        "text_value": rec["text_value"],
        "included_count": included.size(),
        "member_count": (rec["members"] as Array).size()}


func group(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not _named(String(rec["grouping_key"])):
        return {"ok": false,
            "reason": "grouping without a rowed grouping key refused"}
    if rec["variant"] not in ["aggregated", "weighted"]:
        return {"ok": false,
            "reason": "grouping requires an aggregated record"}
    var values := {}
    var empty_groups: Array = []
    for g in rec["declared_groups"]:
        var members: Array = []
        for m in _included(rec):
            if String(m.get("group", "")) == String(g):
                members.append(m)
        if members.is_empty():
            empty_groups.append(String(g))
            match String(rec["empty_handling"]):
                "zero":
                    values[String(g)] = 0.0
                "blank":
                    values[String(g)] = ""
                "omitted":
                    pass
                "explicit_empty_marker":
                    values[String(g)] = "(empty)"
        else:
            values[String(g)] = float(_compute(rec,
                members,
                rec["variant"] == "weighted")["value"])
    rec["group_values"] = values
    rec["empty_groups"] = empty_groups
    rec["variant"] = "empty_group" \
        if not empty_groups.is_empty() else "grouped"
    rec["events"].append("group:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "group_values": values.duplicate(),
        "empty_groups": empty_groups.duplicate()}


func apply_weighting(rid: String,
        basis: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(rec["weighting_rule"]) != "rowed_weights" \
            or basis != String(rec["weighting_basis"]):
        return {"ok": false,
            "reason": "weighting invented contrary to rows refused"}
    if rec["variant"] != "aggregated":
        return {"ok": false,
            "reason": "weighting requires an aggregated record"}
    var computed := _compute(rec, _included(rec), true)
    var over := _apply_overflow(rec,
        float(computed["value"]))
    if not over["ok"]:
        return over
    rec["value"] = over["value"]
    rec["variant"] = "overflowed" \
        if bool(over["overflowed"]) else "weighted"
    rec["events"].append("weight:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "value": rec["value"]}


func apply_rounding(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(rec["rounding_direction"]) == "none":
        return {"ok": false,
            "reason": "rounding invented contrary to rows refused"}
    if rec["variant"] not in ["aggregated", "grouped",
            "weighted", "empty_group"]:
        return {"ok": false,
            "reason": "rounding requires an aggregated record; overflowed is never rounded"}
    var factor := pow(10.0,
        float(int(rec["rounding_precision"])))
    var scaled := float(rec["value"]) * factor
    var rounded := 0.0
    match String(rec["rounding_direction"]):
        "floor":
            rounded = floor(scaled)
        "ceil":
            rounded = ceil(scaled)
        "nearest_half_up":
            rounded = floor(scaled + 0.5)
        "truncate":
            rounded = float(int(scaled))
    rec["value"] = rounded / factor
    rec["variant"] = "rounded"
    rec["events"].append("round:" + String(
        rec["rounding_stage"]))
    return {"ok": true, "variant": "rounded",
        "value": rec["value"],
        "stage": rec["rounding_stage"]}


func disaggregate(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["variant"] in ["unaggregated",
            "no_aggregation", "disaggregated"]:
        return {"ok": false,
            "reason": "nothing aggregated to disaggregate"}
    if String(rec["disaggregation_rule"]) \
            == "lossy_no_restore":
        rec["variant"] = "disaggregated"
        rec["events"].append("disaggregate:lossy")
        return {"ok": true, "variant": "disaggregated",
            "members": [],
            "lost": "member values did not survive aggregation and are lost, stated in words, interim"}
    var members: Array = []
    for m in _included(rec):
        members.append({"id": String(m.get("id", "")),
            "value": m.get("value", 0)})
    rec["variant"] = "disaggregated"
    rec["events"].append("disaggregate:"
        + String(rec["disaggregation_rule"]))
    return {"ok": true, "variant": "disaggregated",
        "members": members, "lost": ""}


func variant_of(rid: String) -> String:
    var rec := _rec(rid)
    return String(rec.get("variant", "unknown"))


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var rec: Dictionary = incoming[rid]
        var variant := String(rec.get("variant", ""))
        if not VARIANTS.has(variant):
            return {"ok": false,
                "reason": "forged variant refused"}
        if String(rec.get("kind", "")) == "none":
            if variant != "no_aggregation" \
                    or not (rec.get("members", []) as Array).is_empty():
                return {"ok": false,
                    "reason": "forged no-aggregation carrying members or presented unaggregated refused"}
            continue
        if variant == "empty_group" \
                and (rec.get("empty_groups", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged empty-group without an empty group refused: empty-group never unaggregated"}
        if variant == "unaggregated" \
                and not (rec.get("included_ids", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged aggregated presented as unaggregated refused"}
        if variant == "overflowed":
            var bound := int(rec.get("overflow_bound", 0))
            if bound <= 0:
                return {"ok": false,
                    "reason": "forged overflowed without a rowed bound refused"}
        if variant == "weighted" \
                and String(rec.get("weighting_rule", "")) \
                    != "rowed_weights":
            return {"ok": false,
                "reason": "forged weighted on an unweighted row refused: weighting invented contrary to rows"}
        if variant in ["grouped", "empty_group"] \
                and not _named(String(
                    rec.get("grouping_key", ""))):
            return {"ok": false,
                "reason": "forged grouped without a grouping key refused"}
        if variant == "rounded" \
                and String(rec.get("rounding_direction", "")) \
                    == "none":
            return {"ok": false,
                "reason": "forged rounded with no rowed rounding refused: overflowed never rounded"}
    _records = incoming.duplicate(true)
    return {"ok": true, "records": _records.size()}
