# SIS Development Roadmap

## Phase 1 — Foundation
- [x] Define product vision and personality principles.
- [x] Define Android + Godot + online-service architecture.
- [x] Add Godot project shell and safe autonomy scaffold.
- [ ] Open the project in Godot on the Android device and verify import/run.
- [ ] Add a visible 3D placeholder character.

## Phase 2 — Embodied character
- [ ] Finalize original SIS visual design.
- [ ] Build or obtain a properly licensed rigged 3D model.
- [ ] Implement idle, walk, turn, stop, and gesture animations.
- [ ] Implement screen-space movement boundaries and edge handling.
- [ ] Profile performance on the target phone.

## Phase 3 — Personality and memory
- [ ] Implement persistent core traits.
- [ ] Add user-controlled learned preferences and relationship memory.
- [ ] Add memory review, correction, pause, and reset controls.
- [ ] Add safe autonomous behavior scheduling and cooldowns.
- [ ] Add respectful disagreement and a consistent conversational voice.

## Phase 4 — Android integration
- [ ] Create Kotlin Android host.
- [ ] Add an explicitly user-enabled floating character overlay.
- [ ] Implement foreground-service and notification behavior where required.
- [ ] Handle Android version differences, lifecycle, and battery restrictions.
- [ ] Test overlay interaction with other apps.

## Phase 5 — Online intelligence
- [x] Design and add a secure HTTPS backend API scaffold with server-side provider credentials.
- [x] Connect the Godot client contract to the backend using a separate bearer token.
- [ ] Deploy and configure the backend with provider credentials, then verify a real device conversation.
- [ ] Add retrieval and source/confidence tracking.
- [ ] Add permission-gated tools and confirmation flows.
- [ ] Add privacy, retention, and account controls.

## Phase 6 — Camera and perception
- [ ] Add opt-in camera access.
- [ ] Start with on-device face landmark and object/scene capabilities where feasible.
- [ ] Distinguish visible facial cues from inferred emotions.
- [ ] Provide visible camera state and immediate stop controls.

## Phase 7 — Release readiness
- [ ] Accessibility and usability review.
- [ ] Security and privacy review.
- [ ] Device compatibility and performance testing.
- [ ] Licensing and intellectual-property audit.
- [ ] Prepare a demonstrable beta and commercialization materials.
