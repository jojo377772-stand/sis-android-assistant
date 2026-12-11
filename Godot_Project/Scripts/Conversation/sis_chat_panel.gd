extends CanvasLayer
## Lightweight typed conversation panel. It does not store or upload chat history.

signal message_submitted(message: String)

var _transcript: RichTextLabel
var _input: LineEdit
var _send_button: Button

func _ready() -> void:
	_build_ui()

func add_message(speaker: String, message: String) -> void:
	if _transcript == null:
		return
	_transcript.append_text("[b]" + speaker + ":[/b] " + message.c_escape() + "\n\n")
	_transcript.scroll_to_line(_transcript.get_line_count())

func set_status(message: String) -> void:
	if _transcript != null:
		_transcript.append_text("[color=gray]" + message.c_escape() + "[/color]\n\n")
		_transcript.scroll_to_line(_transcript.get_line_count())

func _build_ui() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 760)
	panel.size = Vector2(688, 490)
	root.add_child(panel)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	panel.add_child(layout)
	var title := Label.new()
	title.text = "SIS • Conversation"
	layout.add_child(title)
	_transcript = RichTextLabel.new()
	_transcript.bbcode_enabled = true
	_transcript.fit_content = false
	_transcript.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_transcript.scroll_active = true
	_transcript.custom_minimum_size = Vector2(0, 320)
	_transcript.text = "SIS offline mode is ready. Replies use simple local conversation rules; no paid API or internet is needed.\n\n"
	layout.add_child(_transcript)
	var controls := HBoxContainer.new()
	layout.add_child(controls)
	_input = LineEdit.new()
	_input.placeholder_text = "Type a message..."
	_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_input.text_submitted.connect(_on_send_pressed)
	controls.add_child(_input)
	_send_button = Button.new()
	_send_button.text = "Send"
	_send_button.pressed.connect(_on_send_pressed)
	controls.add_child(_send_button)

func _on_send_pressed(_unused_text: String = "") -> void:
	var message := _input.text.strip_edges()
	if message.is_empty():
		return
	_input.clear()
	message_submitted.emit(message)

func set_waiting(waiting: bool) -> void:
	_send_button.disabled = waiting
	_input.editable = not waiting
