class_name RawParser
extends RefCounted

## Generic classic DF raw-file parser, first-class OSDF system.
##
## Raw format facts (0.47.05, measured over the 78 shipped object
## files: 17 OBJECT types, 981 distinct tokens, 110,518 token
## instances): a file starts with its own name on line 1, then
## [OBJECT:TYPE], then a sequence of bracketed tokens [NAME:arg:arg].
## Text outside brackets is comment and carries no meaning. Object
## definition tokens (CREATURE, ITEM_WEAPON, INORGANIC, ...) start a
## new object; every following token belongs to it until the next
## definition. There is no nesting and no escaping inside brackets.
##
## This parser is deliberately semantics-free: it produces the token
## stream grouped by object, with line numbers and parse errors, so
## per-type interpreters (creature, material, body, language, ...)
## consume one exact stream instead of each re-scanning text. Mod
## compatibility falls out: any well-formed raw file parses.
##
## No Bay 12 raw content ships with OSDF. This parses files the user
## supplies locally; derived tables ship only where factual.

## Tokens that begin a new object definition, by OBJECT type. The
## first argument is the object id. Measured from the shipped raws;
## unknown definition tokens still parse as ordinary tokens.
const DEFINITION_TOKENS := {
	"CREATURE": ["CREATURE"],
	"ITEM": ["ITEM_AMMO", "ITEM_ARMOR", "ITEM_FOOD", "ITEM_GLOVES",
		"ITEM_HELM", "ITEM_INSTRUMENT", "ITEM_PANTS", "ITEM_SHIELD",
		"ITEM_SHOES", "ITEM_SIEGEAMMO", "ITEM_TOOL", "ITEM_TOY",
		"ITEM_TRAPCOMP", "ITEM_WEAPON"],
	"INORGANIC": ["INORGANIC"],
	"PLANT": ["PLANT"],
	"REACTION": ["REACTION"],
	"BODY": ["BODY"],
	"BODY_DETAIL_PLAN": ["BODY_DETAIL_PLAN"],
	"BUILDING": ["BUILDING_WORKSHOP", "BUILDING_FURNACE"],
	"CREATURE_VARIATION": ["CREATURE_VARIATION"],
	"DESCRIPTOR_COLOR": ["COLOR"],
	"DESCRIPTOR_PATTERN": ["PATTERN"],
	"DESCRIPTOR_SHAPE": ["SHAPE"],
	"ENTITY": ["ENTITY"],
	"INTERACTION": ["INTERACTION"],
	"LANGUAGE": ["WORD", "TRANSLATION", "SYMBOL"],
	"MATERIAL_TEMPLATE": ["MATERIAL_TEMPLATE"],
	"TISSUE_TEMPLATE": ["TISSUE_TEMPLATE"],
}


## Parse raw text. Returns {
##   object_type: String, objects: [{id, kind, line, tokens:
##   [{name, args, line}]}], errors: [{line, message}],
##   token_count: int, distinct_tokens: int }
static func parse_text(text: String) -> Dictionary:
	var objects: Array = []
	var errors: Array = []
	var object_type := ""
	var current: Dictionary = {}
	var token_count := 0
	var distinct := {}
	var lines := text.split("\n")
	for li in lines.size():
		var line := lines[li]
		var pos := 0
		while true:
			var open := line.find("[", pos)
			if open == -1:
				break
			var close := line.find("]", open)
			if close == -1:
				errors.append({"line": li + 1,
					"message": "unclosed token"})
				break
			var inner := line.substr(open + 1, close - open - 1)
			pos = close + 1
			if inner.is_empty():
				errors.append({"line": li + 1,
					"message": "empty token"})
				continue
			var parts := inner.split(":")
			var name := parts[0]
			var args: Array = []
			for pi in range(1, parts.size()):
				args.append(parts[pi])
			token_count += 1
			distinct[name] = true
			if name == "OBJECT":
				object_type = args[0] if not args.is_empty() else ""
				continue
			var defs: Array = DEFINITION_TOKENS.get(object_type, [])
			if name in defs:
				current = {
					"id": args[0] if not args.is_empty() else "",
					"kind": name,
					"line": li + 1,
					"tokens": [],
				}
				objects.append(current)
				continue
			if current.is_empty():
				errors.append({"line": li + 1,
					"message": "token before any object: " + name})
				continue
			current["tokens"].append(
				{"name": name, "args": args, "line": li + 1})
	return {
		"object_type": object_type,
		"objects": objects,
		"errors": errors,
		"token_count": token_count,
		"distinct_tokens": distinct.size(),
	}


## Coverage audit over many parsed files: per OBJECT type file/object
## counts and the union of distinct token names. Feed it parse_text
## results; use it to measure interpreter coverage against the full
## 981-token shipped vocabulary.
static func coverage(results: Array) -> Dictionary:
	var by_type := {}
	var all_tokens := {}
	var total_objects := 0
	var total_tokens := 0
	for r in results:
		var t := str(r.get("object_type", ""))
		if not by_type.has(t):
			by_type[t] = {"files": 0, "objects": 0, "tokens": 0}
		by_type[t]["files"] += 1
		by_type[t]["objects"] += r["objects"].size()
		by_type[t]["tokens"] += int(r["token_count"])
		total_objects += r["objects"].size()
		total_tokens += int(r["token_count"])
		for obj in r["objects"]:
			for tok in obj["tokens"]:
				all_tokens[tok["name"]] = true
	return {
		"by_type": by_type,
		"total_objects": total_objects,
		"total_tokens": total_tokens,
		"distinct_tokens": all_tokens.size(),
	}


## All tokens of one name on an object, in file order.
static func tokens_named(obj: Dictionary, name: String) -> Array:
	var out: Array = []
	for tok in obj.get("tokens", []):
		if tok["name"] == name:
			out.append(tok)
	return out


## First token of a name, or {} when absent. Absence is meaningful in
## raws (defaults apply), never an error by itself.
static func first_token(obj: Dictionary, name: String) -> Dictionary:
	for tok in obj.get("tokens", []):
		if tok["name"] == name:
			return tok
	return {}
