extends Node
## Local-only memory store. Nothing is uploaded or collected automatically.
## Call remember_event/set_preference only after an intentional, user-approved interaction.

const MEMORY_PATH := "user://sis_memory.json"
const MAX_EVENTS := 40
const MAX_PREFERENCES := 50
const MAX_EVENT_LENGTH := 240
const MAX_KEY_LENGTH := 64
const MAX_STRING_VALUE_LENGTH := 240

const BLOCKED_KEY_PARTS := [
	"password", "passwd", "secret", "token", "api_key", "apikey",
	"credential", "health", "medical", "diagnosis", "religion",
	"politic", "sexual", "bank", "card_number"
]
const BLOCKED_CATEGORIES := [
	"health", "medical", "credentials", "financial", "political",
	"religious", "sexual", "sensitive"
]

var _events: Array[Dictionary] = []
var _preferences: Dictionary = {}

func _ready() -> void:
	load_memory()

func remember_event(event_text: String, category: String = "general") -> bool:
	var clean_text := event_text.strip_edges()
	var clean_category := category.strip_edges().to_lower()
	if clean_text.is_empty() or clean_text.length() > MAX_EVENT_LENGTH:
		return false
	if clean_category in BLOCKED_CATEGORIES:
		return false

	_events.append({
		"text": clean_text,
		"category": clean_category,
		"unix_time": int(Time.get_unix_time_from_system())
	})
	while _events.size() > MAX_EVENTS:
		_events.pop_front()
	return save_memory()

func set_preference(key: String, value: Variant) -> bool:
	var clean_key := key.strip_edges().to_lower()
	if not _is_safe_key(clean_key) or not _is_supported_value(value):
		return false
	if value is String and value.length() > MAX_STRING_VALUE_LENGTH:
		return false

	_preferences[clean_key] = value
	while _preferences.size() > MAX_PREFERENCES:
		var oldest_key: Variant = _preferences.keys()[0]
		_preferences.erase(oldest_key)
	return save_memory()

func get_preference(key: String, default_value: Variant = null) -> Variant:
	return _preferences.get(key.strip_edges().to_lower(), default_value)

func get_recent_memories(limit: int = 10) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var safe_limit := clampi(limit, 0, MAX_EVENTS)
	var start_index := maxi(0, _events.size() - safe_limit)
	for index in range(start_index, _events.size()):
		result.append(_events[index].duplicate(true))
	return result

func get_all_preferences() -> Dictionary:
	return _preferences.duplicate(true)

func save_memory() -> bool:
	var file := FileAccess.open(MEMORY_PATH, FileAccess.WRITE)
	if file == null:
		push_warning("SIS memory could not be opened for writing.")
		return false
	var payload := {
		"version": 1,
		"events": _events,
		"preferences": _preferences
	}
	file.store_string(JSON.stringify(payload))
	file.close()
	return true

func load_memory() -> bool:
	_events.clear()
	_preferences.clear()
	if not FileAccess.file_exists(MEMORY_PATH):
		return true

	var file := FileAccess.open(MEMORY_PATH, FileAccess.READ)
	if file == null:
		push_warning("SIS memory file exists but could not be opened.")
		return false
	var raw_text := file.get_as_text()
	file.close()

	var parsed: Variant = JSON.parse_string(raw_text)
	if not parsed is Dictionary:
		push_warning("SIS memory file is invalid JSON; starting with empty memory.")
		return false
	if int(parsed.get("version", 0)) != 1:
		push_warning("SIS memory version is unsupported; starting with empty memory.")
		return false

	var stored_events: Variant = parsed.get("events", [])
	if stored_events is Array:
		for item in stored_events:
			if item is Dictionary and item.get("text") is String and item.get("category") is String:
				var category := str(item.get("category", "general")).to_lower()
				var event_text := str(item.get("text", ""))
				if category not in BLOCKED_CATEGORIES and not event_text.is_empty():
					_events.append({
						"text": event_text.left(MAX_EVENT_LENGTH),
						"category": category,
						"unix_time": int(item.get("unix_time", 0))
					})
	while _events.size() > MAX_EVENTS:
		_events.pop_front()

	var stored_preferences: Variant = parsed.get("preferences", {})
	if stored_preferences is Dictionary:
		for key in stored_preferences:
			var clean_key := str(key).to_lower()
			var value: Variant = stored_preferences[key]
			if _is_safe_key(clean_key) and _is_supported_value(value):
				if not (value is String and value.length() > MAX_STRING_VALUE_LENGTH):
					_preferences[clean_key] = value
	while _preferences.size() > MAX_PREFERENCES:
		_preferences.erase(_preferences.keys()[0])
	return true

func clear_memory() -> bool:
	_events.clear()
	_preferences.clear()
	return save_memory()

func _is_safe_key(key: String) -> bool:
	if key.is_empty() or key.length() > MAX_KEY_LENGTH:
		return false
	for blocked_part in BLOCKED_KEY_PARTS:
		if key.contains(blocked_part):
			return false
	return true

func _is_supported_value(value: Variant) -> bool:
	return value is String or value is bool or value is int or value is float
