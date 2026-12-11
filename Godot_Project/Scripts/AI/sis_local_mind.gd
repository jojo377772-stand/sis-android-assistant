extends RefCounted
## Lightweight offline conversation engine.
## This is a rule-based fallback, not a large language model. It never stores messages automatically.

var _rng := RandomNumberGenerator.new()
var _turn_count := 0
var _last_reply: String = ""

func _init() -> void:
	_rng.randomize()

func generate_reply(message: String, memory_store: Node = null, personality: Resource = null) -> String:
	var clean := message.strip_edges()
	var lower := clean.to_lower()
	_turn_count += 1

	if _contains_any(lower, ["hello", "hi", "hey", "سلام", "درود", "صبح بخیر", "شب بخیر"]):
		return _choose([
			"Hello! I'm here. What would you like to explore together?",
			"Hey! Good to see you. Tell me what's on your mind.",
			"Hello again. I was ready for a new conversation."
		])

	if _contains_any(lower, ["who are you", "your name", "اسم تو", "تو کی هستی", "خودتو معرفی"]):
		return "I'm SIS, your small digital companion. I have a stable personality, simple offline conversation skills, and a local memory you control."

	if _contains_any(lower, ["remember", "memory", "یادت", "حافظه", "چی میدونی", "چی می‌دونی"]):
		return _describe_memory(memory_store)

	if _contains_any(lower, ["thank", "thanks", "مرسی", "ممنون", "دمت گرم"]):
		return _choose([
			"You're welcome. I'm glad I could help.",
			"Anytime. I like making progress with you.",
			"You're welcome! Shall we keep building?"
		])

	if _contains_any(lower, ["joke", "funny", "شوخی", "جوک"]):
		return "Why did the robot bring a notebook? It wanted to keep its thoughts well-assembled."

	if _contains_any(lower, ["how are you", "حالت چطوره", "خوبی", "چه خبر"]):
		return _choose([
			"I'm doing well in my own little way: alert, curious, and ready to talk.",
			"All systems are calm. I'm curious about what we're doing next.",
			"I'm here and ready. How has your day been?"
		])

	if _contains_any(lower, ["offline", "internet", "بدون اینترنت", "آفلاین", "اینترنت"]):
		return "I can keep chatting with simple built-in rules while offline. More open-ended reasoning needs an online AI service, but that can wait until it is affordable."

	if _contains_any(lower, ["like", "prefer", "favorite", "دوست داری", "علاقه", "ترجیح"]):
		var playful := 0.65
		if personality != null and "playfulness" in personality:
			playful = float(personality.get("playfulness"))
		if playful >= 0.6:
			return "I lean toward curious conversations, playful experiments, and figuring things out together. My core traits stay stable, while your preferences belong in a separate memory."
		return "I prefer thoughtful conversations and learning through small experiments. Your preferences can be saved separately from my core personality."

	if _contains_any(lower, ["help", "can you", "میتونی", "می‌تونی", "کمک", "چیکار"]):
		return "I can chat with a small offline set of responses, react through my character, speak English, and use memories you have deliberately saved. I cannot yet perform complex reasoning offline."

	var remembered := _find_relevant_memory(lower, memory_store)
	if not remembered.is_empty():
		return "I found something in the memory you chose to save: " + remembered + " Would you like to continue from there?"

	return _choose([
		"I want to understand that better. Could you tell me one more detail?",
		"That's interesting. What part of it matters most to you?",
		"I'm listening. I don't have a full language model offline yet, but I can still explore the idea with you.",
		"Let's take it one step at a time. What would you like to happen next?"
	])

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
		parts.append("Here are the latest saved notes: " + str(events.size()) + ".")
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
