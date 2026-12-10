extends Node
## Native platform TTS wrapper with a restrained human/robot voice profile.
## Actual voice quality and language availability depend on voices installed on Android.

signal speech_started
signal speech_finished
signal speech_unavailable(reason: String)

@export_range(0.0, 2.0, 0.01) var voice_pitch: float = 0.94
@export_range(0.1, 2.0, 0.01) var voice_rate: float = 0.96
@export_range(0, 100, 1) var voice_volume: int = 82
@export var preferred_language: String = "fa"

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
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		speech_unavailable.emit("Text-to-speech is not supported on this device.")
		return false
	if _voice_id.is_empty():
		_resolve_voice()
	if _voice_id.is_empty():
		speech_unavailable.emit("No installed system voice was found.")
		return false

	DisplayServer.tts_speak(
		clean_text,
		_voice_id,
		voice_volume,
		voice_pitch,
		voice_rate,
		_next_utterance_id,
		interrupt
	)
	_next_utterance_id += 1
	return true

func stop_speaking() -> void:
	if DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		DisplayServer.tts_stop()

func set_language(language_code: String) -> bool:
	var clean_code := language_code.strip_edges().to_lower()
	if clean_code.is_empty():
		return false
	preferred_language = clean_code
	_voice_id = ""
	_resolve_voice()
	return not _voice_id.is_empty()

func get_voice_status() -> Dictionary:
	return {
		"available": not _voice_id.is_empty(),
		"language": preferred_language,
		"voice_id": _voice_id,
		"pitch": voice_pitch,
		"rate": voice_rate
	}

func _resolve_voice() -> void:
	_voice_id = ""
	if not DisplayServer.has_feature(DisplayServer.FEATURE_TEXT_TO_SPEECH):
		return

	var language_voices := DisplayServer.tts_get_voices_for_language(preferred_language)
	if not language_voices.is_empty():
		_voice_id = language_voices[0]
		return

	# Persian may not be installed on every Android device. Prefer a natural
	# English fallback rather than passing an invalid voice identifier.
	if preferred_language != "en":
		var english_voices := DisplayServer.tts_get_voices_for_language("en")
		if not english_voices.is_empty():
			_voice_id = english_voices[0]
			return

	var all_voices := DisplayServer.tts_get_voices()
	if not all_voices.is_empty():
		var first_voice: Variant = all_voices[0]
		if first_voice is Dictionary:
			_voice_id = str(first_voice.get("id", ""))
