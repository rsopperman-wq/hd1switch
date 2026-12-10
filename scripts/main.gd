extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")


func _ready() -> void:
	_build_lighting()
	_build_arena()
	var player := PLAYER_SCENE.instantiate()
	player.position = Vector3(0.0, 0.05, 8.0)
	add_child(player)


func _build_lighting() -> void:
	var world := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.035, 0.055, 0.075)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.55, 0.62, 0.7)
	environment.ambient_light_energy = 0.55
	world.environment = environment
	add_child(world)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_color = Color(0.78, 0.86, 1.0)
	sun.light_energy = 1.25
	add_child(sun)


func _build_arena() -> void:
	# Primitive shapes are temporary original placeholders, not game assets.
	_add_box("Ground", Vector3(0.0, -0.25, 0.0), Vector3(40.0, 0.5, 40.0), Color(0.16, 0.19, 0.20))
	_add_box("North barrier", Vector3(0.0, 1.5, -20.0), Vector3(40.0, 3.0, 0.5), Color(0.21, 0.25, 0.27))
	_add_box("South barrier", Vector3(0.0, 1.5, 20.0), Vector3(40.0, 3.0, 0.5), Color(0.21, 0.25, 0.27))
	_add_box("West barrier", Vector3(-20.0, 1.5, 0.0), Vector3(0.5, 3.0, 40.0), Color(0.21, 0.25, 0.27))
	_add_box("East barrier", Vector3(20.0, 1.5, 0.0), Vector3(0.5, 3.0, 40.0), Color(0.21, 0.25, 0.27))

	_add_box("Cover A", Vector3(-4.0, 0.75, 1.0), Vector3(2.4, 1.5, 1.2), Color(0.28, 0.33, 0.34))
	_add_box("Cover B", Vector3(4.0, 0.75, -3.0), Vector3(2.4, 1.5, 1.2), Color(0.28, 0.33, 0.34))
	_add_box("Supply crate placeholder", Vector3(0.0, 0.55, -7.0), Vector3(1.5, 1.1, 1.5), Color(0.42, 0.34, 0.20))


func _add_box(box_name: String, box_position: Vector3, box_size: Vector3, box_color: Color) -> void:
	var body := StaticBody3D.new()
	body.name = box_name
	body.position = box_position
	body.add_to_group("arena_geometry")

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = box_size
	collision.shape = shape
	body.add_child(collision)

	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = box_size
	var material := StandardMaterial3D.new()
	material.albedo_color = box_color
	material.roughness = 0.88
	mesh.material = material
	mesh_instance.mesh = mesh
	body.add_child(mesh_instance)
	add_child(body)
