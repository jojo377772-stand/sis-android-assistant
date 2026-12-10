extends CharacterBody3D
## Procedural SIS character prototype with articulated limbs and local animation.
## The mesh blockout is generated at runtime; no imported model is required.

@export var animation_speed: float = 2.4
@export var walk_swing: float = 0.48
@export var idle_bob: float = 0.025

var _time := 0.0
var _wander_direction := Vector3.FORWARD
var _wander_change_timer := 0.0
var _intent: StringName = &"IDLE"
var _torso: Node3D
var _head: Node3D
var _left_arm: Node3D
var _right_arm: Node3D
var _left_elbow: Node3D
var _right_elbow: Node3D
var _left_leg: Node3D
var _right_leg: Node3D
var _left_knee: Node3D
var _right_knee: Node3D

var _shell := StandardMaterial3D.new()
var _dark := StandardMaterial3D.new()
var _accent := StandardMaterial3D.new()
var _glow := StandardMaterial3D.new()
var _joint := StandardMaterial3D.new()

func _ready() -> void:
	_setup_materials()
	_build_character()
	set_intent(&"IDLE")

func set_intent(next_intent: StringName) -> void:
	_intent = next_intent

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= 18.0 * delta
	else:
		velocity.y = 0.0
	if _intent == &"WANDER":
		_wander_change_timer -= delta
		if _wander_change_timer <= 0.0:
			_wander_change_timer = randf_range(2.0, 4.0)
			_wander_direction = _wander_direction.rotated(Vector3.UP, randf_range(-1.1, 1.1)).normalized()
		if global_position.x > 2.1:
			_wander_direction.x = -absf(_wander_direction.x)
		elif global_position.x < -2.1:
			_wander_direction.x = absf(_wander_direction.x)
		if global_position.z > 2.1:
			_wander_direction.z = -absf(_wander_direction.z)
		elif global_position.z < -2.1:
			_wander_direction.z = absf(_wander_direction.z)
		_wander_direction = _wander_direction.normalized()
		velocity.x = _wander_direction.x * 0.72
		velocity.z = _wander_direction.z * 0.72
		var target_yaw := atan2(-velocity.x, -velocity.z)
		rotation.y = lerp_angle(rotation.y, target_yaw, delta * 3.0)
	else:
		velocity.x = move_toward(velocity.x, 0.0, 2.8 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 2.8 * delta)
	move_and_slide()

func _process(delta: float) -> void:
	_time += delta * animation_speed
	if _torso == null:
		return

	var swing := sin(_time) * walk_swing
	var bob := absf(sin(_time * 2.0)) * idle_bob
	var target_left_arm := 0.0
	var target_right_arm := 0.0
	var target_left_leg := 0.0
	var target_right_leg := 0.0
	var target_head_yaw := sin(_time * 0.55) * 0.035

	match _intent:
		&"WANDER":
			target_left_leg = swing
			target_right_leg = -swing
			target_left_arm = -swing * 0.72
			target_right_arm = swing * 0.72
			_left_knee.rotation.x = maxf(0.0, swing) * 0.35
			_right_knee.rotation.x = maxf(0.0, -swing) * 0.35
		&"LOOK_AROUND":
			target_head_yaw = sin(_time * 1.4) * 0.42
		&"PLAYFUL_GESTURE":
			target_right_arm = -1.45 + sin(_time * 3.0) * 0.18
			target_left_arm = -0.18
		&"SIT":
			target_left_leg = -0.45
			target_right_leg = -0.45
			bob *= 0.25
		_:
			bob *= 0.45

	_left_arm.rotation.x = lerpf(_left_arm.rotation.x, target_left_arm, delta * 5.0)
	_right_arm.rotation.x = lerpf(_right_arm.rotation.x, target_right_arm, delta * 5.0)
	_left_leg.rotation.x = lerpf(_left_leg.rotation.x, target_left_leg, delta * 5.0)
	_right_leg.rotation.x = lerpf(_right_leg.rotation.x, target_right_leg, delta * 5.0)
	_head.rotation.y = lerpf(_head.rotation.y, target_head_yaw, delta * 3.0)
	_torso.position.y = 1.24 + bob

	if _intent != &"WANDER":
		_left_knee.rotation.x = lerpf(_left_knee.rotation.x, 0.0, delta * 5.0)
		_right_knee.rotation.x = lerpf(_right_knee.rotation.x, 0.0, delta * 5.0)
	_left_elbow.rotation.x = lerpf(_left_elbow.rotation.x, -0.08, delta * 4.0)
	_right_elbow.rotation.x = lerpf(_right_elbow.rotation.x, -0.08, delta * 4.0)

func _setup_materials() -> void:
	_shell.albedo_color = Color(0.72, 0.79, 0.82)
	_shell.metallic = 0.62
	_shell.roughness = 0.34
	_dark.albedo_color = Color(0.045, 0.07, 0.09)
	_dark.metallic = 0.5
	_dark.roughness = 0.3
	_accent.albedo_color = Color(0.04, 0.68, 0.72)
	_accent.metallic = 0.55
	_accent.roughness = 0.28
	_glow.albedo_color = Color(0.08, 0.85, 1.0)
	_glow.emission_enabled = true
	_glow.emission = Color(0.04, 0.55, 0.9)
	_glow.emission_energy_multiplier = 1.5
	_joint.albedo_color = Color(0.13, 0.17, 0.2)
	_joint.metallic = 0.78
	_joint.roughness = 0.28

func _build_character() -> void:
	_torso = Node3D.new()
	_torso.name = "TorsoPivot"
	add_child(_torso)
	_torso.position.y = 1.24
	_make_box(_torso, "TorsoShell", Vector3(0.72, 0.82, 0.42), Vector3.ZERO, _shell)
	_make_box(_torso, "ChestPanel", Vector3(0.44, 0.31, 0.035), Vector3(0.0, 0.08, -0.225), _dark)
	_make_box(_torso, "ChestDisplay", Vector3(0.2, 0.055, 0.025), Vector3(0.0, 0.075, -0.25), _glow)
	_make_box(_torso, "LowerTrim", Vector3(0.74, 0.075, 0.44), Vector3(0.0, -0.38, 0.0), _dark)
	_make_cylinder(_torso, "Neck", 0.13, 0.18, Vector3(0.0, 0.49, 0.0), _joint)

	_head = Node3D.new()
	_head.name = "HeadPivot"
	_torso.add_child(_head)
	_head.position = Vector3(0.0, 0.78, 0.0)
	_make_box(_head, "HeadShell", Vector3(0.62, 0.56, 0.5), Vector3.ZERO, _shell)
	_make_box(_head, "FacePlate", Vector3(0.49, 0.31, 0.035), Vector3(0.0, -0.015, -0.26), _dark)
	_make_sphere(_head, "LeftEye", 0.067, Vector3(-0.135, 0.025, -0.29), _glow)
	_make_sphere(_head, "RightEye", 0.067, Vector3(0.135, 0.025, -0.29), _glow)
	_make_box(_head, "MouthLight", Vector3(0.13, 0.025, 0.018), Vector3(0.0, -0.12, -0.29), _accent)
	_make_box(_head, "ForeheadMark", Vector3(0.16, 0.045, 0.025), Vector3(0.0, 0.245, -0.12), _accent)
	_make_sphere(_head, "LeftEar", 0.095, Vector3(-0.34, 0.0, 0.0), _joint)
	_make_sphere(_head, "RightEar", 0.095, Vector3(0.34, 0.0, 0.0), _joint)

	_left_arm = _make_arm(-1.0, "Left")
	_right_arm = _make_arm(1.0, "Right")
	_left_leg = _make_leg(-1.0, "Left")
	_right_leg = _make_leg(1.0, "Right")

func _make_arm(side: float, label: String) -> Node3D:
	var pivot := Node3D.new()
	pivot.name = label + "ShoulderPivot"
	add_child(pivot)
	pivot.position = Vector3(side * 0.43, 1.57, 0.0)
	_make_sphere(pivot, "ShoulderJoint", 0.15, Vector3.ZERO, _joint)
	_make_cylinder(pivot, "UpperArm", 0.105, 0.39, Vector3(0.0, -0.25, 0.0), _shell)
	var elbow := Node3D.new()
	elbow.name = label + "ElbowPivot"
	pivot.add_child(elbow)
	elbow.position.y = -0.47
	_make_sphere(elbow, "ElbowJoint", 0.105, Vector3.ZERO, _joint)
	_make_cylinder(elbow, "Forearm", 0.095, 0.34, Vector3(0.0, -0.19, 0.0), _shell)
	_make_sphere(elbow, "Hand", 0.105, Vector3(0.0, -0.4, -0.015), _accent)
	if side < 0.0:
		_left_elbow = elbow
	else:
		_right_elbow = elbow
	return pivot

func _make_leg(side: float, label: String) -> Node3D:
	var pivot := Node3D.new()
	pivot.name = label + "HipPivot"
	add_child(pivot)
	pivot.position = Vector3(side * 0.205, 0.82, 0.0)
	_make_sphere(pivot, "HipJoint", 0.13, Vector3.ZERO, _joint)
	_make_cylinder(pivot, "Thigh", 0.14, 0.39, Vector3(0.0, -0.23, 0.0), _shell)
	var knee := Node3D.new()
	knee.name = label + "KneePivot"
	pivot.add_child(knee)
	knee.position.y = -0.45
	_make_sphere(knee, "KneeJoint", 0.115, Vector3.ZERO, _joint)
	_make_cylinder(knee, "Shin", 0.115, 0.34, Vector3(0.0, -0.19, 0.0), _shell)
	_make_box(knee, "Foot", Vector3(0.25, 0.13, 0.38), Vector3(0.0, -0.39, -0.09), _dark)
	if side < 0.0:
		_left_knee = knee
	else:
		_right_knee = knee
	return pivot

func _make_box(parent: Node3D, part_name: String, size: Vector3, pos: Vector3, material: Material) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name
	var mesh := BoxMesh.new()
	mesh.size = size
	part.mesh = mesh
	part.material_override = material
	part.position = pos
	parent.add_child(part)
	return part

func _make_sphere(parent: Node3D, part_name: String, radius: float, pos: Vector3, material: Material) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	part.mesh = mesh
	part.material_override = material
	part.position = pos
	parent.add_child(part)
	return part

func _make_cylinder(parent: Node3D, part_name: String, radius: float, height: float, pos: Vector3, material: Material) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	part.mesh = mesh
	part.material_override = material
	part.position = pos
	parent.add_child(part)
	return part
