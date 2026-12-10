extends Node
## Connects the local autonomy selector to the procedural character.

@onready var brain: Node = get_node("../AutonomousBrain")
@onready var character: Node = get_node("../SISCharacter")

func _ready() -> void:
	brain.intent_selected.connect(_on_intent_selected)

func _on_intent_selected(intent: StringName) -> void:
	character.set_intent(intent)
