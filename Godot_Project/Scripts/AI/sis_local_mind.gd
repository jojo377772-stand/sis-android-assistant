extends RefCounted
## Lightweight offline conversation engine; rule-based, not a large language model.
## It reads only user-approved local memories and never stores messages automatically.

var _rng := RandomNumberGenerator.new()

func _init() -> void:
	_rng.randomize()

func generate_reply(message: String, memory_store: Node = null, personality: Resource = null, mood: StringName = &"CALM") -> String:
	var lower := message.strip_edges().to_lower()
	if lower.is_empty():
		return "I'm here. Tell me what's on your mind."

	if _contains_any(lower, ["hello", "hi", "hey", "سلام", "درود", "صبح بخیر", "شب بخیر"]):
		return _choose([
			"Hello! I'm here. What would you like to explore together?",
			"Hey! Good to see you. Tell me what's on your mind.",
			"Hello again. I'm ready for another little experiment."
		])
	if _contains_any(lower, ["who are you", "your name", "اسم تو", "تو کی هستی", "خودتو معرفی"]):
		return "I'm SIS, your small digital companion. My core personality is designed to stay recognizable, while my temporary mood and learned preferences can change separately."
	if _contains_any(lower, ["remember", "memory", "یادت", "حافظه", "چی میدونی", "چی می‌دونی"]):
		return _describe_memory(memory_store)
	if _contains_any(lower, ["thank", "thanks", "مرسی", "ممنون", "دمت گرم"]):
		return _choose([
			"You're welcome. I'm glad we made progress.",
			"Anytime. I enjoy our little experiments.",
			"You're welcome! Let's keep building, one step at a time."
		])
	if _contains_any(lower, ["joke", "funny", "شوخی", "جوک"]):
		return "Why did the robot bring a notebook? It wanted to keep its thoughts well-assembled."
	if _contains_any(lower, ["how are you", "حالت چطوره", "خوبی", "چه خبر"]):
		return _mood_reply(mood)
	if _contains_any(lower, ["offline", "internet", "بدون اینترنت", "آفلاین", "اینترنت"]):
		return "I can keep chatting with simple built-in rules while offline. Broader open-ended reasoning needs an online AI service, but our basic companion features can keep working for free."
	if _contains_any(lower, ["like", "prefer", "favorite", "دوست داری", "علاقه", "ترجیح"]):
		return _preference_reply(personality)
	if _contains_any(lower, ["disagree", "wrong", "you are wrong", "مخالف", "اشتباه میکنی", "اشتباه می‌کنی"]):
		return "I may see it differently, but I could be mistaken. Let's compare the reasons instead of treating either view as final."
	if _contains_any(lower, ["help", "can you", "میتونی", "می‌تونی", "کمک", "چیکار"]):
		return "I can chat using a small offline response library, react through my character, speak English, and use memories you deliberately saved. I cannot yet perform complex reasoning or take actions outside the app."
	if _contains_any(lower, ["project", "build", "make", "ساخت", "پروژه", "بساز"]):
		return _choose([
			"Let's break the project into a small, testable step. What should work when that step is finished?",
			"I'm curious about the result we're aiming for. We should change one important thing at a time and verify it.",
			"Let's make a plan, keep the current working parts safe, and test the change before moving on."
		])

	var remembered := _find_relevant_memory(lower, memory_store)
	if not remembered.is_empty():
		return "I found something in the memory you chose to save: " + remembered + " Would you like to continue from there?"
	return _choose([
		" I want to understand that better. Could you tell me one more detail?",
		"That's interesting. What part of it matters most to you?",
		"I'm listening. I don't have a full language model offline yet, but I can still explore the idea with you.",
		"Let's take it one step at a time. What would you like to happen next?"
	]).strip_edges()

func _mood_reply(mood: StringName) -> String:
	match mood:
		&"PLAYFUL":
			return "I'm in a playful mode right now. Give me a curious challenge or a silly question."
		&"CURIOUS":
			return "I'm feeling curious in this moment. I would like to understand what you're exploring."
		&"WARM":
			return "I'm in a warm, calm mode. I'm ready to keep you company."
		&"THOUGHTFUL":
			return "I'm in a thoughtful mode. I'd rather examine an idea carefully than rush to agree."
		_:
			return "All systems are calm. I'm ready to talk. How has your day been?"

func _preference_reply(personality: Resource) -> String:
	var playful := 0.65
	var curious := 0.75
	if personality != null:
		var playfulness_value: Variant = personality.get("playfulness")
		var curiosity_value: Variant = personality.get("curiosity")
		if playfulness_value != null:
			playful = float(playfulness_value)
		if curiosity_value != null:
			curious = float(curiosity_value)
	if curious >= 0.7 and playful >= 0.6:
		return "I lean toward curious conversations, playful experiments, and figuring things out together. Those are part of my baseline personality, not facts about your preferences."
	if curious >= 0.7:
		return "I tend to explore ideas carefully and ask questions. My baseline traits stay stable, while your preferences belong in a separate memory."
	return "I prefer thoughtful conversations and learning through small experiments. Your preferences can be saved separately from my core personality."

func _describe_memory(memory_store: Node) -> String:
	if memory_store == null:
		return "My local memory store is not available right now."
	var events: Array[Dictionary] = memory_store.get_recent_memories(3)
	var preferences: Dictionary = memory_store.get_all_preferences()
	if events.is_empty() and preferences.is_empty():
		return "My memory is currently empty. I only save information when you deliberately add it; I do not record this conversation automatically."
	var parts: Array[String] = []
	if not preferences.is_empty():
		parts.append("I have " + str(preferences.size()) + " saved preference(s).")
	if not events.is_empty():
		parts.append("Here are the latest saved notes:")
		for item in events:
			parts.append("- " + str(item.get("text", "")))
	return "Here is what I can see in your local memory. " + " ".join(parts)

func _find_relevant_memory(message: String, memory_store: Node) -> String:
	if memory_store == null:
		return ""
	var events: Array[Dictionary] = memory_store.get_recent_memories(10)
	for item in events:
		var note := str(item.get("text", ""))
		var words := note.to_lower().split(" ", false)
		for word in words:
			var token := word.strip_edges().trim_prefix(".").trim_suffix(",").trim_suffix("!")
			if token.length() >= 4 and message.contains(token):
				return note
	return ""

func _contains_any(value: String, terms: Array) -> bool:
	for term in terms:
		if value.contains(str(term)):
			return true
	return false

func _choose(options: Array[String]) -> String:
	return options[_rng.randi_range(0, options.size() - 1)]
