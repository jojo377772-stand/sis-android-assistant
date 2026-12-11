extends CanvasLayer
## Small touch-friendly panel for trying SIS's English-only system voice.

var _voice_output: Node
var _status_label: Label

func setup(voice_output: Node) -> void:
	_voice_output = voice_output
	if is_node_ready():
		_refresh_status()

func _ready() -> void:
	_build_ui()
	if _voice_output != null:
		_refresh_status()

func _build_ui() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	var panel := PanelContainer.new()
	panel.position = Vector2(16, 16)
	panel.size = Vector2(340, 148)
	root.add_child(panel)
	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 8)
	panel.add_child(layout)
	var title := Label.new()
	title.text = "SIS • Voice / صدای SIS"
	layout.add_child(title)
	_status_label = Label.new()
	_status_label.text = "در حال بررسی صدای دستگاه..."
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(_status_label)
	var actions := HBoxContainer.new()
	layout.add_child(actions)
	var test_button := Button.new()
	test_button.text = "آزمایش صدا"
	test_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	test_button.pressed.connect(_on_test_pressed)
	actions.add_child(test_button)
	var stop_button := Button.new()
	stop_button.text = "توقف"
	stop_button.pressed.connect(_on_stop_pressed)
	actions.add_child(stop_button)

func _on_test_pressed() -> void:
	if _voice_output == null:
		_status_label.text = "سامانه صدا هنوز آماده نیست."
		return
	var accepted: bool = _voice_output.speak_text("Hello. I'm SIS. It's nice to meet you.")
	if accepted:
		_status_label.text = "در حال پخش نمونه انگلیسی..."
	else:
		_refresh_status()

func _on_stop_pressed() -> void:
	if _voice_output != null:
		_voice_output.stop_speaking()
		_status_label.text = "صدا متوقف شد."

func _refresh_status() -> void:
	if _voice_output == null:
		return
	var status: Dictionary = _voice_output.get_voice_status()
	if status.get("available", false):
		_status_label.text = "پروفایل طبیعی-رباتیک آماده است. زبان: English"
	else:
		_status_label.text = "صدای انگلیسی در دستگاه نصب یا فعال نیست؛ SIS صحبت نمی‌کند."
