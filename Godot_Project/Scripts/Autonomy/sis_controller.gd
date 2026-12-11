extends Node
## Connects local autonomy, user-controlled memory, English voice, and conversation.

@export var ai_backend_url: String = ""
@export var ai_backend_token: String = ""

const MemoryStore = preload("res://Scripts/Memory/sis_memory_store.gd")
const MemoryPanel = preload("res://Scripts/Memory/sis_memory_panel.gd")
const VoiceOutput = preload("res://Scripts/Voice/sis_voice_output.gd")
const VoicePanel = preload("res://Scripts/Voice/sis_voice_panel.gd")
const AIClient = preload("res://Scripts/AI/sis_ai_client.gd")
const ChatPanel = preload("res://Scripts/Conversation/sis_chat_panel.gd")
const LocalMind = preload("res://Scripts/AI/sis_local_mind.gd")

@onready var brain: Node = get_node("../AutonomousBrain")
@onready var character: Node = get_node("../SISCharacter")

var memory_store: Node
var voice_output: Node
var ai_client: Node
var chat_panel: Node
var local_mind: RefCounted
var _pending_message: String = ""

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

	local_mind = LocalMind.new()

	ai_client = AIClient.new()
	ai_client.name = "AIClient"
	ai_client.backend_url = ai_backend_url.strip_edges()
	ai_client.backend_token = ai_backend_token.strip_edges()
	add_child(ai_client)
	ai_client.reply_received.connect(_on_ai_reply_received)
	ai_client.request_failed.connect(_on_ai_request_failed)

	chat_panel = ChatPanel.new()
	chat_panel.name = "ChatPanel"
	add_child(chat_panel)
	chat_panel.message_submitted.connect(_on_message_submitted)

	brain.intent_selected.connect(_on_intent_selected)

func _on_intent_selected(intent: StringName) -> void:
	character.set_intent(intent)

func _on_message_submitted(message: String) -> void:
	_pending_message = message
	chat_panel.add_message("You", message)
	chat_panel.set_waiting(true)
	if ai_client.backend_url.is_empty() or ai_client.backend_token.is_empty():
		_reply_offline()
		return
	ai_client.send_message(message)

func _reply_offline() -> void:
	chat_panel.set_waiting(false)
	var offline_reply: String = local_mind.generate_reply(_pending_message, memory_store, brain.personality)\n\tchat_panel.add_message("SIS", offline_reply)
	_pending_message = ""
	# All spoken replies pass through the existing English-only voice service.
	if voice_output != null:
		voice_output.speak_text(offline_reply, true)

func chat_panel_reply_text() -> String:
	# The offline reply is the last SIS transcript entry; keep speech independent of UI parsing.
	if local_mind == null:
		return ""
	return local_mind.get_last_reply()

func _on_ai_reply_received(reply: String) -> void:
	chat_panel.set_waiting(false)
	chat_panel.add_message("SIS", reply)
	if voice_output != null:
		voice_output.speak_text(reply)

func _on_ai_request_failed(reason: String) -> void:
	chat_panel.set_status("Online AI unavailable. Switching to free offline mode.")
	_reply_offline()

func speak_text(text: String, interrupt: bool = true) -> bool:
	if voice_output == null:
		return false
	return voice_output.speak_text(text, interrupt)

func stop_speaking() -> void:
	if voice_output != null:
		voice_output.stop_speaking()
