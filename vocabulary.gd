extends RefCounted

const LEVELS := ["Fàcil", "Intermedi", "Avançat"]
const CATEGORIES := ["sinonímia", "relació funcional", "objecte i finalitat",
	"professió i lloc de treball", "causa i efecte", "associació conceptual"]
const PATH := "res://vocabulari.json"

static func load_pools() -> Dictionary:
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(PATH))
	if not parsed is Array:
		return {}
	var pools := {}
	for level in LEVELS:
		pools[level] = []
	var ids := {}
	var targets := {}
	for row in parsed:
		if not row is Dictionary:
			return {}
		var id: Variant = row.get("id")
		var target: Variant = row.get("target")
		var level: Variant = row.get("difficulty")
		var answers: Variant = row.get("answers")
		if not _word(id) or not _word(target) or not pools.has(level):
			return {}
		if ids.has(id) or targets.has(target.to_lower()) or row.get("category") not in CATEGORIES:
			return {}
		if not answers is Array or answers.size() != 4 or row.get("correct") not in answers:
			return {}
		var distinct := {}
		for answer in answers:
			if not _word(answer) or distinct.has(answer.to_lower()):
				return {}
			distinct[answer.to_lower()] = true
		ids[id] = true
		targets[target.to_lower()] = true
		pools[level].append(row)
	for level in LEVELS:
		if pools[level].size() < 50:
			return {}
	return pools

static func _word(value: Variant) -> bool:
	return value is String and not value.is_empty() and value == value.strip_edges()
