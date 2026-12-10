extends Node
## English-only native TTS. Persian/Arabic-script input is rejected.

signal speech_started
signal speech_finished
signal speech_unavailable(reason: String)

@export_range(0.0, 2.0, 0.01) var voice_pitch: float = 0.94
@export_range(0.1, 2.0, 0.01) var voice_rate: float = 0.96
@export_range(0, 100, 1) var voice_volume: int = 82

const REQUIRED_LANGUAGE := "en"
const ARABIC_SCRIPT_RANGES := [
	Vector2i(0x0600, 0x06FF),
	Vector2i(0x0750, 0x077F),
	Vector2i(0x08A0, 0x08FF),
	Vector2i(0xFB50, 0xFDFF),
	Vector2i(0xFE70, 0xFEFF)
]

var _voice_id := ""
var _was_speaking := false
var _next_utterance_id := 1

func _ready() -> void:
	_resolve_voice()

func _process(_delta: float) -> void:
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		return
	var speaking := DisplayServer.tts_is_speaking()
	if speaking and not _was_speaking:
		_was_speaking = true
		speech_started.emit()
	elif not speaking and _was_speaking:
		_was_speaking = false
		speech_finished.emit()

func speak_text(text: String, interrupt: bool = true) -> bool:
	var clean_text := text.strip_edges()
	if clean_text.is_empty():
		return false
	if _contains_non_english_script(clean_text):
		speech_unavailable.emit("English-only voice: Arabic-script text is not allowed.")
		return false
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		speech_unavailable.emit("Text-to-speech is not supported on this device.")
		return false
	if _voice_id.is_empty():
		_resolve_voice()
	if _voice_id.is_empty():
		speech_unavailable.emit("No English system voice is installed or available.")
		return false
	DisplayServer.tts_speak(clean_text, _voice_id, voice_volume, voice_pitch, voice_rate, _next_utterance_id, interrupt)
	_next_utterance_id += 1
	return true

func stop_speaking() -> void:
	if DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		DisplayServer.tts_stop()

func set_language(language_code: String) -> bool:
	if language_code.strip_edges().to_lower() != REQUIRED_LANGUAGE:
		return false
	_resolve_voice()
	return not _voice_id.is_empty()

func get_voice_status() -> Dictionary:
	return {
		"available": not _voice_id.is_empty(),
		"language": REQUIRED_LANGUAGE,
		"voice_id": _voice_id,
		"pitch": voice_pitch,
		"rate": voice_rate
	}

func _contains_non_english_script(value: String) -> bool:
	for index in range(value.length()):
		var codepoint := value.unicode_at(index)
		for script_range in ARABIC_SCRIPT_RANGES:
			if codepoint >= script_range.x and codepoint <= script_range.y:
				return true
	return false

func _resolve_voice() -> void:
	_voice_id = ""
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		return
	var english_voices := DisplayServer.tts_get_voices_for_language(REQUIRED_LANGUAGE)
	if not english_voices.is_empty():
		_voice_id = english_voices[0]
