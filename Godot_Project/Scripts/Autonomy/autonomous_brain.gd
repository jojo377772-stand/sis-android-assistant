extends Node
## Local, safe intent selector. It never performs device actions.

signal intent_selected(intent: StringName)

@export var decision_interval_seconds: float = 6.5
@export_range(0.0, 1.0, 0.01) var autonomous_activity: float = 0.72
@export_range(0.0, 1.0, 0.01) var curiosity: float = 0.75
@export_range(0.0, 1.0, 0.01) var playfulness: float = 0.65

@export var personality: SISPersonalityProfile

var _rng := RandomNumberGenerator.new()
var _countdown := 1.5

func _ready() -> void:
	_rng.randomize()
	if personality == null:
		personality = SISPersonalityProfile.new()

func _process(delta: float) -> void:
	_countdown -= delta
	if _countdown > 0.0:
		return
	_countdown = decision_interval_seconds * _rng.randf_range(0.8, 1.25)
	_choose_intent()

func _choose_intent() -> void:
	if _rng.randf() > autonomous_activity:
		intent_selected.emit(&"IDLE")
		return

	var idle_weight := 0.8
	var look_weight := 0.45 + personality.curiosity
	var play_weight := 0.25 + personality.playfulness
	var wander_weight := 0.55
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
