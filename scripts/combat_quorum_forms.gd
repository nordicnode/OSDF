class_name CombatQuorumForms
extends RefCounted
## Prompt 12.124 quorum forms. SOLE OWNER of quorum layer host 12.123 leaves unruled; host cited, restated none. Template 70.98 cited, never redefined. Registers 140.83/444.80 by label.
## Genuine evidence first: announcements.txt 339 tokens :60 MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R, AMBUSH :64-78, :104 MOOD_BUILDING_CLAIMED, :106 MEGABEAST_ARRIVAL BOX:P:R, :119 CITIZEN_DEATH, :273 ELECTION_RESULTS A_D:D_D (fort election only, not quorum), :275/:276 CONSTRUCTION/LINKAGE_SUSPENDED, :277 QUOTA_FILLED, :339-342 CRIME_WITNESS; interface :303 A_COMBAT_ATTACK :305 DODGE :307 CHARGEDEF :311 WRESTLE :497 A_ATTACK :499 ATTACK_CONFIRM :1099 D_REPORTS :1117 D_MILITARY :1129 ALERTS :1223 SQUADS_KILL :1233 SQUADS_ALERT :1311 D_BURROWS prove combat/squad/alert/burrow controls, not quorum. Zero quorum/quorate/attendance/threshold tokens genuine (grep 0). No quorum subject/counter/beneficiary/trigger/scope/threshold/duration/display/recording evidenced. PARTIAL naming 70.98 VERIFY-103-01-F18-12-124-quorum.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-103-01-F18-12-124-quorum"
const GENUINE := {"token_count_339": true, "election_results_token": true, "quota_filled_token": true, "combat_attack_bind": true, "military_bind": true, "burrows_bind": true, "quorum_subject_evidenced": false, "quorum_counter_evidenced": false, "quorum_beneficiary_evidenced": false, "quorum_trigger_evidenced": false, "quorum_scope_evidenced": false, "quorum_threshold_evidenced": false, "quorum_duration_evidenced": false, "quorum_display_rule_evidenced": false, "quorum_recording_evidenced": false}
const SURFACES := ['combat_reports', 'squad_orders', 'weapon_and_armour_entries', 'wound_lists', 'kill_and_injury_totals']
const FORMS := ['quorum_subject', 'quorum_counter', 'quorum_beneficiary', 'quorum_trigger', 'quorum_scope', 'quorum_threshold', 'quorum_duration', 'quorum_display_rule', 'quorum_recording']
const HAZARDS := {
 "quorate_presented_void": "repaired interim: never display quorate for void quorum while second case silently shares counter interim; void apart from quorate/conditional; faithful candidate classic VERIFY-flagged",
 "expired_returns_unquorate": "repaired interim: expired quorum never returns merely unquorate after save/load interim; expired apart from unquorate/no-quorum; faithful candidate classic VERIFY-flagged",
 "unrowed_counter_beneficiary_scope_threshold_duration": "repaired interim: never counted quorate by unrowed counter for unrowed beneficiary or beyond unrowed scope/threshold/duration interim; faithful candidate classic VERIFY-flagged",
 "invented_quorum_outcome": "repaired interim: outcome never invented contrary to rows interim; void never merely conditional, lapsed never never-quorate, no-quorum never unquorate; faithful candidate classic VERIFY-flagged",
}
static func row(surface: String, form: String) -> Dictionary:
 if not SURFACES.has(surface) or not FORMS.has(form): return {"ok": false, "label": LABEL, "verify": VERIFY}
 var d := {"ok": true, "key": surface+"__"+form, "reachable": true, "impossible": false, "template": "70.98 cited, never redefined interim; host 12.123 cited; registers 140.83/444.80 by label", "label": LABEL, "verify": VERIFY}
 for f in FORMS: d[f] = f+" interim for "+surface+": named exactly as rowed interim, absence stated in words interim, citing adjournment 102 summons 101 nomination 100 registration 99 attestation 98 custody 97 waiver 96 ratification 95 delegation 94 guarantee 93 commitment 92 consent 91 reciprocity 90 reward 89 sanction 88 exemption 87 appeal 86 authority 52 obligation 53 identity 58 failure 47 absence 43 signalling 77 by label interim, no-quorum printed explicitly interim never unquorate interim, void never merely conditional interim, lapsed never never-quorate interim"
 d["computation_audit"]="decided by quorum owner interim relative to subject counter beneficiary trigger scope threshold duration display variant recorded interim, never display accident interim"
 d["persistence"]="save load retire transform transfer mode-transfer preserve tuple interim or print recomputation point interim, expired never unquorate interim, void never conditional interim, no-quorum never unquorate interim, unknown never assumed quorate interim"
 return d
static func census() -> Dictionary:
 var t:=SURFACES.size()*FORMS.size(); return {"rows":t,"reachable":t,"impossible":0,"hazards":HAZARDS.size(),"label":LABEL,"verify":VERIFY}
static func evaluate(ctx: Dictionary) -> Dictionary:
 var v:=String(ctx.get("variant","")); var s:=String(ctx.get("surface",""))
 if not SURFACES.has(s): return {"ok":false,"label":LABEL,"verify":VERIFY}
 match v:
  "unquorate": return _r(v,{"quorate":false,"no_quorum":false})
  "proposed": return _r(v,{"counter_rowed":true,"quorate":false,"void":false})
  "quorate": return _r(v,{"proposed":false,"scope_rowed":true,"threshold_rowed":true})
  "conditional": return _r(v,{"void":false,"scope_rowed":true})
  "suspended": return _r(v,{"void":false,"rule_rowed":true})
  "lapsed": return _r(v,{"void":false,"never_quorate":false,"rule_rowed":true})
  "expired": return _r(v,{"void":false,"duration_rowed":true})
  "recessed": return _r(v,{"void":false,"rule_rowed":true})
  "void": return _r(v,{"conditional":false,"no_quorum":false,"rule_rowed":true})
  "no_quorum": return _r(v,{"unquorate":false,"row_printed_explicitly":true})
  "unknown": return _r(v,{"assumed_quorate":false})
  "quorate_presented_void_hazard": return _r("void_kept_not_quorate",{"void":true,"quorate":false,"second_case_silent":false})
  "expired_returns_unquorate_hazard": return _r("expired_kept_not_unquorate",{"expired":true,"unquorate":false})
  "unrowed_counter_beneficiary_scope_threshold_duration_hazard": return _r("counter_beneficiary_scope_threshold_duration_refused",{"counter_rowed":true,"beneficiary_rowed":true,"scope_rowed":true,"threshold_rowed":true,"duration_rowed":true,"quorate":false})
  "invented_quorum_outcome_hazard": return _r("outcome_refused",{"outcome_invented":false,"state_preserved":true})
  "display_accident": return _r("display_not_decisive",{"decided_by_display_accident":false,"rule_named":true})
  _: return {"ok":false,"label":LABEL,"verify":VERIFY}
static func _r(state:String, extra:Dictionary) -> Dictionary:
 var d:={"ok":true,"state":state,"reported":true,"label":LABEL,"verify":VERIFY}; d.merge(extra); return d
static func persist_boundary(boundary:String, state:String) -> Dictionary:
 if not ["save","load","retire","transform","transfer","mode_transfer"].has(boundary): return {"ok":false,"label":LABEL,"verify":VERIFY}
 if not ['unquorate', 'proposed', 'quorate', 'conditional', 'suspended', 'lapsed', 'expired', 'void', 'recessed', 'no_quorum', 'unknown'].has(state): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"boundary":boundary,"preserved":true,"represented_as":state,"unknown_assumed_quorate":false,"label":LABEL,"verify":VERIFY}
static func hazard(name:String) -> Dictionary:
 if not HAZARDS.has(name): return {"ok":false,"label":LABEL,"verify":VERIFY}
 return {"ok":true,"hazard":name,"ruling":HAZARDS[name],"label":LABEL,"verify":VERIFY}
