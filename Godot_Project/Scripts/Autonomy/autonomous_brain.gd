extends Node
## Lightweight local behavior selector.
## It selects harmless character intents only; it cannot operate phone features.

enum Intent {
	IDLE,
	WANDER,
	LOOK_AROUND,
	PLAYFUL_GESTURE,
	SIT
}

signal intent_selected(intent: Intent)

@export var personality: SISPersonalityProfile
@export_range(2.0, 30.0, 0.5) var decision_interval_seconds: float = 7.0
@export_range(0.0, 1.0, 0.01) var autonomous_activity: float = 0.65

var _rng := RandomNumberGenerator.new()
var _time_until_decision: float = 1.0


func _ready() -> void:
	_rng.randomize()
	if personality == null:
		personality = SISPersonalityProfile.new()


func _process(delta: float) -> void:
	_time_until_decision -= delta
	if _time_until_decision > 0.0:
		return

	_time_until_decision = decision_interval_seconds * _rng.randf_range(0.8, 1.25)
	_choose_next_intent()


func _choose_next_intent() -> void:
	# Low activity means SIS rests more often.
	if _rng.randf() > autonomous_activity:
		intent_selected.emit(Intent.IDLE)
		return

	var curiosity_weight := personality.curiosity
	var playful_weight := personality.playfulness
	var wander_weight := 0.35
	var total := 0.8 + curiosity_weight + playful_weight + wander_weight
	var roll := _rng.randf() * total

	if roll < 0.8:
		intent_selected.emit(Intent.IDLE)
	elif roll < 0.8 + curiosity_weight:
		intent_selected.emit(Intent.LOOK_AROUND)
	elif roll < 0.8 + curiosity_weight + playful_weight:
		intent_selected.emit(Intent.PLAYFUL_GESTURE)
	else:
		intent_selected.emit(Intent.WANDER)
