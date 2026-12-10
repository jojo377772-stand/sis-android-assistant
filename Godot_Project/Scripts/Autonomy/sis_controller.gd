extends Node
## Connects local autonomy, memory, and voice services to the character.

const MemoryStore = preload("res://Scripts/Memory/sis_memory_store.gd")
const MemoryPanel = preload("res://Scripts/Memory/sis_memory_panel.gd")
const VoiceOutput = preload("res://Scripts/Voice/sis_voice_output.gd")
const VoicePanel = preload("res://Scripts/Voice/sis_voice_panel.gd")

@onready var brain: Node = get_node("../AutonomousBrain")
@onready var character: Node = get_node("../SISCharacter")

var memory_store: Node
var voice_output: Node

func _ready() -> void:
	memory_store = MemoryStore.new()
	memory_store.name = "MemoryStore"
	add_child(memory_store)

	var memory_panel := MemoryPanel.new()
	memory_panel.name = "MemoryPanel"
	add_child(memory_panel)
	memory_panel.setup(memory_store)

	voice_output = VoiceOutput.new()
	voice_output.name = "VoiceOutput"
	add_child(voice_output)

	var voice_panel := VoicePanel.new()
	voice_panel.name = "VoicePanel"
	add_child(voice_panel)
	voice_panel.setup(voice_output)

	brain.intent_selected.connect(_on_intent_selected)

func _on_intent_selected(intent: StringName) -> void:
	character.set_intent(intent)

func speak_text(text: String, interrupt: bool = true) -> bool:
	if voice_output == null:
		return false
	return voice_output.speak_text(text, interrupt)

func stop_speaking() -> void:
	if voice_output != null:
		voice_output.stop_speaking()
