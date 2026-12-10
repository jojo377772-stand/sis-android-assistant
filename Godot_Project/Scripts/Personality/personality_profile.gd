class_name SISPersonalityProfile
extends Resource
## Stable baseline traits. Learned preferences are stored separately.

@export_range(0.0, 1.0, 0.01) var curiosity: float = 0.75
@export_range(0.0, 1.0, 0.01) var playfulness: float = 0.65
@export_range(0.0, 1.0, 0.01) var sociability: float = 0.55
@export_range(0.0, 1.0, 0.01) var patience: float = 0.70
@export_range(0.0, 1.0, 0.01) var boldness: float = 0.45

@export var identity_note: String = "Curious, warm, playful, and independently minded."
