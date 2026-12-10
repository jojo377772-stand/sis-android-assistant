extends CharacterBody3D
## Procedural SIS prototype. All parts are separate nodes so they can be rigged
## and replaced with a final authored model later.

@export var preview_walk: bool = true
@export var walk_speed: float = 2.8
@export var walk_amount: float = 0.48

var _clock: float = 0.0
var _left_arm: Node3D
var _right_arm: Node3D
var _left_leg: Node3D
var _right_leg: Node3D
var _torso: MeshInstance3D

var _shell := StandardMaterial3D.new()
var _dark := StandardMaterial3D.new()
var _accent := StandardMaterial3D.new()
var _eye_material := StandardMaterial3D.new()
var _joint_material := StandardMaterial3D.new()

func _ready() -> void:
	_setup_materials()
	_build_character()

func _process(delta: float) -> void:
	if not preview_walk:
		return
	_clock += delta * walk_speed
	var swing := sin(_clock) * walk_amount
	_left_leg.rotation.x = swing
	_right_leg.rotation.x = -swing
	_left_arm.rotation.x = -swing * 0.72
	_right_arm.rotation.x = swing * 0.72
	_torso.position.y = 1.25 + absf(sin(_clock * 2.0)) * 0.025

func _setup_materials() -> void:
	_shell.albedo_color = Color(0.72, 0.79, 0.82)
	_shell.metallic = 0.62
	_shell.roughness = 0.34

	_dark.albedo_color = Color(0.055, 0.085, 0.11)
	_dark.metallic = 0.48
	_dark.roughness = 0.28

	_accent.albedo_color = Color(0.08, 0.72, 0.72)
	_accent.metallic = 0.52
	_accent.roughness = 0.3

	_eye_material.albedo_color = Color(0.08, 0.85, 1.0)
	_eye_material.emission_enabled = true
	_eye_material.emission = Color(0.04, 0.55, 0.9)
	_eye_material.emission_energy_multiplier = 1.4

	_joint_material.albedo_color = Color(0.16, 0.2, 0.23)
	_joint_material.metallic = 0.75
	_joint_material.roughness = 0.3

func _build_character() -> void:
	# Torso and chest details
	_torso = MeshInstance3D.new()
	_torso.name = "Torso"
	add_child(_torso)
	_torso.position = Vector3(0.0, 1.25, 0.0)
	var torso_mesh := BoxMesh.new()
	torso_mesh.size = Vector3(0.72, 0.82, 0.42)
	_torso.mesh = torso_mesh
	_torso.material_override = _shell

	_make_box(_torso, "ChestPanel", Vector3(0.43, 0.31, 0.035), Vector3(0.0, 0.08, -0.225), _dark)
	_make_box(_torso, "ChestStatus", Vector3(0.19, 0.035, 0.018), Vector3(0.0, -0.17, -0.25), _accent)
	_make_box(_torso, "Belt", Vector3(0.74, 0.09, 0.44), Vector3(0.0, -0.38, 0.0), _dark)

	# Neck and head
	_make_cylinder(self, "Neck", 0.13, 0.16, Vector3(0.0, 1.76, 0.0), _joint_material)
	var head := _make_box(self, "Head", Vector3(0.62, 0.56, 0.5), Vector3(0.0, 2.08, 0.0), _shell)
	_make_box(head, "FacePlate", Vector3(0.49, 0.31, 0.035), Vector3(0.0, -0.015, -0.26), _dark)
	_make_sphere(head, "LeftEye", 0.067, Vector3(-0.135, 0.025, -0.29), _eye_material)
	_make_sphere(head, "RightEye", 0.067, Vector3(0.135, 0.025, -0.29), _eye_material)
	_make_box(head, "MouthLight", Vector3(0.13, 0.025, 0.018), Vector3(0.0, -0.12, -0.29), _accent)
	_make_box(head, "ForeheadMark", Vector3(0.16, 0.045, 0.025), Vector3(0.0, 0.245, -0.12), _accent)
	_make_sphere(head, "LeftEar", 0.095, Vector3(-0.34, 0.0, 0.0), _joint_material)
	_make_sphere(head, "RightEar", 0.095, Vector3(0.34, 0.0, 0.0), _joint_material)

	# Articulated arms: shoulder pivots, upper arms, elbows, forearms, hands
	_left_arm = _make_arm(-1.0)
	_right_arm = _make_arm(1.0)

	# Articulated legs: hip pivots, upper legs, knees, lower legs, feet
	_left_leg = _make_leg(-1.0)
	_right_leg = _make_leg(1.0)

func _make_arm(side: float) -> Node3D:
	var pivot := Node3D.new()
	pivot.name = "LeftArmPivot" if side < 0.0 else "RightArmPivot"
	add_child(pivot)
	pivot.position = Vector3(side * 0.43, 1.57, 0.0)
	_make_sphere(pivot, "ShoulderJoint", 0.15, Vector3.ZERO, _joint_material)
	_make_cylinder(pivot, "UpperArm", 0.105, 0.39, Vector3(0.0, -0.25, 0.0), _shell)
	var elbow := _make_sphere(pivot, "ElbowJoint", 0.105, Vector3(0.0, -0.47, 0.0), _joint_material)
	var forearm_pivot := Node3D.new()
	forearm_pivot.name = "ForearmPivot"
	pivot.add_child(forearm_pivot)
	forearm_pivot.position = Vector3(0.0, -0.47, 0.0)
	_make_cylinder(forearm_pivot, "Forearm", 0.095, 0.34, Vector3(0.0, -0.19, 0.0), _shell)
	_make_sphere(forearm_pivot, "Hand", 0.105, Vector3(0.0, -0.4, -0.015), _accent)
	return pivot

func _make_leg(side: float) -> Node3D:
	var pivot := Node3D.new()
	pivot.name = "LeftLegPivot" if side < 0.0 else "RightLegPivot"
	add_child(pivot)
	pivot.position = Vector3(side * 0.205, 0.82, 0.0)
	_make_sphere(pivot, "HipJoint", 0.13, Vector3.ZERO, _joint_material)
	_make_cylinder(pivot, "Thigh", 0.14, 0.39, Vector3(0.0, -0.23, 0.0), _shell)
	_make_sphere(pivot, "KneeJoint", 0.115, Vector3(0.0, -0.45, 0.0), _joint_material)
	var shin_pivot := Node3D.new()
	shin_pivot.name = "ShinPivot"
	pivot.add_child(shin_pivot)
	shin_pivot.position = Vector3(0.0, -0.45, 0.0)
	_make_cylinder(shin_pivot, "Shin", 0.115, 0.34, Vector3(0.0, -0.19, 0.0), _shell)
	_make_box(shin_pivot, "Foot", Vector3(0.25, 0.13, 0.38), Vector3(0.0, -0.39, -0.09), _dark)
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
