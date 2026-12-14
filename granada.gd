extends RigidBody3D
@export var explosion_scene: PackedScene
@export var explosion_damage: float = 1000.0

@onready var explosion_area: Area3D = $ExplosionArea
@onready var fuse_timer: Timer = $FuseTimer

var exploded := false


func _ready() -> void:
	fuse_timer.timeout.connect(_explode)
	fuse_timer.start()



func _explode() -> void:
	if exploded:
		return

	exploded = true

	if explosion_scene != null:
		var effect := explosion_scene.instantiate() as Node3D

		get_tree().current_scene.add_child(effect)
		effect.global_position = global_position

	var bodies := explosion_area.get_overlapping_bodies()

	for body in bodies:
		if not body is Node3D:
			continue

		if not body.has_method("take_damage"):
			continue

		if _has_line_of_sight(body):
			body.take_damage(explosion_damage)

	queue_free()

func _has_line_of_sight(body: Node3D) -> bool:
	var target_position := body.global_position + Vector3.UP * 0.8

	var query := PhysicsRayQueryParameters3D.create(
		global_position,
		target_position
	)

	query.exclude = [get_rid()]
	query.collision_mask = 0xFFFFFFFF

	var result := get_world_3d().direct_space_state.intersect_ray(query)

	return not result.is_empty() and result["collider"] == body
