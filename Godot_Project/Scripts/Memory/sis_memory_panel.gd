extends CanvasLayer
## Explicit, user-operated memory review and entry panel.

var memory_store: Node
var _panel: PanelContainer
var _event_input: LineEdit
var _preference_key: LineEdit
var _preference_value: LineEdit
var _category: OptionButton
var _memory_list: VBoxContainer
var _status: Label
var _clear_button: Button
var _clear_armed := false

func _ready() -> void:
	layer = 20
	_build_ui()

func setup(store: Node) -> void:
	memory_store = store
	if is_node_ready():
		_refresh_memories()

func _build_ui() -> void:
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)

	var toggle := Button.new()
	toggle.text = "SIS • حافظه"
	toggle.position = Vector2(370, 16)
	toggle.size = Vector2(190, 54)
	toggle.pressed.connect(_toggle_panel)
	root.add_child(toggle)

	_panel = PanelContainer.new()
	_panel.position = Vector2(370, 78)
	_panel.size = Vector2(688, 470)
	_panel.visible = false
	root.add_child(_panel)

	var scroll_all := ScrollContainer.new()
	scroll_all.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll_all.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_panel.add_child(scroll_all)

	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 12)
	outer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll_all.add_child(outer)

	var heading := Label.new()
	heading.text = "مدیریت حافظه SIS"
	heading.add_theme_font_size_override("font_size", 26)
	outer.add_child(heading)

	var intro := Label.new()
	intro.text = "فقط مواردی ذخیره می‌شوند که خودت اینجا وارد کنی."
	intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	outer.add_child(intro)

	var event_title := Label.new()
	event_title.text = "ذخیره یک خاطره یا رویداد"
	outer.add_child(event_title)

	_event_input = LineEdit.new()
	_event_input.placeholder_text = "مثلاً: رنگ مورد علاقه‌ام آبی است"
	_event_input.max_length = 240
	outer.add_child(_event_input)

	_category = OptionButton.new()
	_category.add_item("عمومی", 0)
	_category.add_item("ترجیح", 1)
	_category.add_item("پروژه", 2)
	_category.add_item("یادآوری", 3)
	outer.add_child(_category)

	var save_event := Button.new()
	save_event.text = "ذخیره خاطره"
	save_event.pressed.connect(_save_event)
	outer.add_child(save_event)

	var pref_title := Label.new()
	pref_title.text = "ذخیره یک ترجیح مشخص"
	outer.add_child(pref_title)

	_preference_key = LineEdit.new()
	_preference_key.placeholder_text = "کلید انگلیسی، مثل favorite_color"
	_preference_key.max_length = 64
	outer.add_child(_preference_key)

	_preference_value = LineEdit.new()
	_preference_value.placeholder_text = "مقدار ترجیح"
	_preference_value.max_length = 240
	outer.add_child(_preference_value)

	var save_preference := Button.new()
	save_preference.text = "ذخیره ترجیح"
	save_preference.pressed.connect(_save_preference)
	outer.add_child(save_preference)

	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	outer.add_child(_status)

	var list_title := Label.new()
	list_title.text = "خاطرات ذخیره‌شده"
	outer.add_child(list_title)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.custom_minimum_size = Vector2(0, 250)
	outer.add_child(scroll)

	_memory_list = VBoxContainer.new()
	_memory_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(_memory_list)

	_clear_button = Button.new()
	_clear_button.text = "پاک‌کردن همه حافظه"
	_clear_button.pressed.connect(_clear_memory)
	outer.add_child(_clear_button)

	var close_button := Button.new()
	close_button.text = "بستن"
	close_button.pressed.connect(func() -> void: _panel.visible = false)
	outer.add_child(close_button)

func _toggle_panel() -> void:
	_panel.visible = not _panel.visible
	if _panel.visible:
		_refresh_memories()

func _save_event() -> void:
	if memory_store == null:
		_set_status("حافظه آماده نیست.")
		return
	var category_names: Array[String] = ["general", "preference", "project", "reminder"]
	var category: String = category_names[_category.selected]
	if memory_store.remember_event(_event_input.text, category):
		_event_input.clear()
		_set_status("خاطره ذخیره شد.")
		_refresh_memories()
	else:
		_set_status("ذخیره انجام نشد؛ متن را بررسی کن.")

func _save_preference() -> void:
	if memory_store == null:
		_set_status("حافظه آماده نیست.")
		return
	if memory_store.set_preference(_preference_key.text, _preference_value.text):
		_preference_key.clear()
		_preference_value.clear()
		_set_status("ترجیح ذخیره شد.")
		_refresh_memories()
	else:
		_set_status("ترجیح ذخیره نشد؛ کلید یا مقدار را بررسی کن.")

func _refresh_memories() -> void:
	if memory_store == null or _memory_list == null:
		return
	for child in _memory_list.get_children():
		child.queue_free()

	var events: Array = memory_store.get_recent_memories(40)
	for event in events:
		var item := Label.new()
		item.text = "• " + str(event.get("text", ""))
		item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_memory_list.add_child(item)

	var preferences: Dictionary = memory_store.get_all_preferences()
	for key in preferences:
		var item := Label.new()
		item.text = "★ " + str(key) + ": " + str(preferences[key])
		item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_memory_list.add_child(item)

	if events.is_empty() and preferences.is_empty():
		var empty_label := Label.new()
		empty_label.text = "هنوز چیزی ذخیره نشده است."
		_memory_list.add_child(empty_label)

func _clear_memory() -> void:
	if memory_store == null:
		return
	if not _clear_armed:
		_clear_armed = true
		_clear_button.text = "برای تأیید پاک‌کردن دوباره بزن"
		return
	var success: bool = memory_store.clear_memory()
	_clear_armed = false
	_clear_button.text = "پاک‌کردن همه حافظه"
	_set_status("حافظه پاک شد." if success else "پاک‌کردن حافظه ناموفق بود.")
	_refresh_memories()

func _set_status(message: String) -> void:
	_status.text = message
