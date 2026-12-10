# SIS Technical Architecture

## Initial architecture

### 1. Godot character runtime
Responsibilities: 3D scene, rigged model, animation state machine, locomotion, movement within the visible screen-space play area, expressive gestures, and local safe-behavior selection.
Language: GDScript.

### 2. Android host application
Responsibilities: lifecycle, runtime permissions, user-controlled floating overlay, foreground-service behavior where required, notification and battery-aware behavior, and secure communication with the Godot runtime/backend.
Language: Kotlin.

The overlay must be validated against target Android versions and device performance. A persistent overlay cannot be guaranteed to survive every OS or battery-management decision.

### 3. Online intelligence service
Future responsibilities: natural-language conversation, reasoning and planning, retrieval from approved sources, tool/action proposals, and policy checks before actions execute.
API secrets must never be embedded in the mobile application.

### 4. Memory and personality service
Responsibilities: user-approved memories, separation of stable traits from learned preferences, bounded gradual updates, inspection/correction/pause/deletion, and confidence/provenance tracking.

## Autonomy loop
1. Observe only permitted app state and user-provided context.
2. Update the character's internal state.
3. Generate candidate intents.
4. Filter candidates through permissions, safety rules, quiet hours, and user settings.
5. Select a low-risk behavior.
6. Execute an animation or request confirmation for consequential actions.
7. Record only appropriate, consented outcomes.

## Action classes
- **A — local presentation:** walk, turn, look, sit, stretch, idle animation. May run autonomously.
- **B — non-sensitive interaction:** brief greeting or playful prompt. Governed by user settings, cooldowns, and quiet hours.
- **C — sensitive or consequential:** camera/microphone use, messages, purchases, external posting, file changes, or sharing data. Requires explicit permission and, where appropriate, confirmation immediately before execution.

## Performance principles
Target a stable modest frame rate on mid-range Android hardware; keep idle loops lightweight; pause/reduce rendering when hidden or screen-off; profile memory, GPU, thermal behavior, and battery consumption.

## Current implementation boundary
The initial scaffold contains a Godot project shell and local autonomy prototype only. It does not yet contain a production character model, Android overlay, online AI, or persistent memory backend.
