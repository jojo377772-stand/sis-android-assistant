extends Node
## Local, safe intent selector. It never performs device actions.
## Core personality stays stable; mood is temporary and interaction-driven.

signal intent_selected(intent: StringName)
signal mood_changed(mood: StringName)

@export var decision_interval_seconds: float = 6.5
@export_range(0.0, 1.0, 0.01) var autonomous_activity: float = 0.72
@export var mood_duration_seconds: float = 24.0

@export var personality: SISPersonalityProfile

var current_mood: StringName = &"CALM"
var _rng := RandomNumberGenerator.new()
var _countdown := 1.5
var _mood_remaining := 0.0

func _ready() -> void:
	_rng.randomize()
	if personality == null:
		personality = SISPersonalityProfile.new()

func _process(delta: float) -> void:
	if _mood_remaining > 0.0:
		_mood_remaining = maxf(0.0, _mood_remaining - delta)
		if _mood_remaining <= 0.0:
			_set_mood(&"CALM")
	_countdown -= delta
	if _countdown > 0.0:
		return
	_countdown = maxf(2.0, decision_interval_seconds) * _rng.randf_range(0.8, 1.25)
	_choose_intent()

## Called only for a message the user has actively submitted.
## This changes temporary mood, never the stable personality traits.
func register_interaction(message: String) -> void:
	var value := message.strip_edges().to_lower()
	if value.is_empty():
		return
	if _contains_any(value, ["joke", "funny", "شوخی", "جوک"]):
		_set_mood(&"PLAYFUL")
	elif _contains_any(value, ["why", "how", "what", "explain", "چرا", "چطور", "چیه", "چیست"]):
		_set_mood(&"CURIOUS")
	elif _contains_any(value, ["thank", "thanks", "ممنون", "مرسی"]):
		_set_mood(&"WARM")
	elif _contains_any(value, ["no", "wrong", "disagree", "اشتباه", "مخالف"]):
		_set_mood(&"THOUGHTFUL")
	else:
		_set_mood(&"CALM")

func _set_mood(next_mood: StringName) -> void:
	if current_mood == next_mood:
		_mood_remaining = mood_duration_seconds
		return
	current_mood = next_mood
	_mood_remaining = mood_duration_seconds
	mood_changed.emit(current_mood)

func _choose_intent() -> void:
	if _rng.randf() > autonomous_activity:
		intent_selected.emit(&"IDLE")
		return

	var idle_weight := 0.9
	var look_weight := 0.35 + personality.curiosity
	var play_weight := 0.15 + personality.playfulness
	var wander_weight := 0.45

	match current_mood:
		&"CURIOUS":
			look_weight *= 1.8
		&"PLAYFUL":
			play_weight *= 2.0
		&"WARM":
			idle_weight *= 1.25
		&"THOUGHTFUL":
			look_weight *= 1.25
			wander_weight *= 0.65

	var total := idle_weight + look_weight + play_weight + wander_weight
	var roll := _rng.randf() * total
	if roll < idle_weight:
		intent_selected.emit(&"IDLE")
	elif roll < idle_weight + look_weight:
		intent_selected.emit(&"LOOK_AROUND")
	elif roll < idle_weight + look_weight + play_weight:
		intent_selected.emit(&"PLAYFUL_GESTURE")
	else:
		intent_selected.emit(&"WANDER")

func _contains_any(value: String, terms: Array) -> bool:
	for term in terms:
		if value.contains(str(term)):
			return true
	return false
