# SIS Technical Architecture

## Runtime components

### 1. Godot character runtime
Responsibilities: 3D character, animation, locomotion, expressive gestures, and safe local behavior selection.
Language: GDScript.

### 2. Local conversation mind (implemented prototype)
- A small rule-based conversation engine runs inside the app with no network or paid API.
- It recognizes a starter set of English and Persian text patterns and always returns English replies, preserving the English-only speech policy.
- It can answer basic identity, greeting, thanks, joke, help, offline, disagreement, project/build, and memory questions.
- It can inspect the user's deliberately saved local notes and preferences. It does not automatically save chat messages.
- This is not an on-device large language model and does not provide open-ended reasoning. Its responses are intentionally limited and predictable.

### 3. Optional online intelligence service
Responsibilities when configured: broader natural-language conversation, reasoning, planning, retrieval from approved sources, and policy checks.
- The app uses the online service only when both the HTTPS backend URL and bearer token are configured.
- If the online request fails, the controller falls back to the local rule-based mind.
- Provider API secrets remain on the server and must never be embedded in the mobile app.
- Online AI is optional; the basic local conversation path does not require it.

### 4. Android host application
Responsibilities: lifecycle, runtime permissions, user-controlled floating overlay, foreground-service behavior where required, notifications, and battery-aware behavior.
Language: Kotlin.
The overlay must be validated against target Android versions and device performance. A persistent overlay cannot be guaranteed to survive every OS or battery-management decision.

### 5. Memory and personality
- Stable personality traits are separate from learned user preferences.
- The current memory store is local JSON, user-controlled, bounded, and manually updated.
- Conversation history is not automatically persisted or uploaded.
- Future work: richer retrieval, explicit consent flows, memory inspection/correction/pause/deletion, and provenance tracking.

## Autonomy loop
1. Observe only permitted app state and user-provided context.
2. Update the character's internal state.
3. Generate candidate intents.
4. Filter candidates through permissions, safety rules, quiet hours, and user settings.
5. Select a low-risk behavior.
6. Execute an animation or request confirmation for consequential actions.
7. Record only appropriate, consented outcomes.

## Temporary mood and interaction state
- Implemented simulated moods: CALM, CURIOUS, PLAYFUL, WARM, and THOUGHTFUL.
- Only an explicit user-submitted chat message can change the current mood.
- Mood returns to CALM after a configurable timeout and never changes the stable personality resource.
- Mood slightly adjusts the weights of safe character presentation intents and can shape offline reply wording.
- This is a lightweight behavioral simulation, not consciousness or a claim of real feelings.

## Action classes
- **A — local presentation:** walk, turn, look, sit, stretch, idle animation. May run autonomously.
- **B — non-sensitive interaction:** brief greeting or playful prompt. Governed by user settings, cooldowns, and quiet hours.
- **C — sensitive or consequential:** camera/microphone use, messages, purchases, external posting, file changes, or sharing data. Requires explicit permission and, where appropriate, confirmation immediately before execution.

## Performance principles
Target a stable modest frame rate on mid-range Android hardware; keep idle loops lightweight; pause/reduce rendering when hidden or screen-off; profile memory, GPU, thermal behavior, and battery consumption.

## Current implementation boundary
The Godot prototype includes a procedural character, local mood-aware autonomy, user-controlled local memory, English-only TTS, typed chat, a rule-based offline conversation fallback, and an optional online AI transport seam. The production character art, Android overlay/host, APK pipeline, semantic memory retrieval, and on-device language model are not complete.
