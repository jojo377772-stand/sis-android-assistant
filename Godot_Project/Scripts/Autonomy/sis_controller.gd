extends Node
## Connects local autonomy to the character and owns the local memory service.

const MemoryStore = preload("res://Scripts/Memory/sis_memory_store.gd")

@onready var brain: Node = get_node("../AutonomousBrain")
@onready var character: Node = get_node("../SISCharacter")

var memory_store: Node

func _ready() -> void:
	memory_store = MemoryStore.new()
	memory_store.name = "MemoryStore"
	add_child(memory_store)
	brain.intent_selected.connect(_on_intent_selected)

func _on_intent_selected(intent: StringName) -> void:
	character.set_intent(intent)
