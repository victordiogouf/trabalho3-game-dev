extends CharacterBody3D

signal collision_with_player

const SPEED = 2

var min_rect: Vector3
var max_rect: Vector3
var min_level: int
var max_level: int

@export var disable_moving: bool = false

var data: GameState.Enemy
var time: float = 0
var change_target: float

func rand_rect_pos() -> Vector3:
	return Vector3(randf_range(min_rect.x, max_rect.x), 0, randf_range(min_rect.z, max_rect.z))

func _ready() -> void:
	if disable_moving:
		return
	position = rand_rect_pos()
	$NavigationAgent3D.target_position = rand_rect_pos()
	data = GameState.create_inimigo(min_level, max_level)
	change_target = randf_range(3,6)

func _physics_process(delta: float) -> void:
	if disable_moving:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if not disable_moving:
		time += delta
	
		if time > change_target: # changes target
			$NavigationAgent3D.target_position = rand_rect_pos()
			time = 0
		
		if $NavigationAgent3D.is_navigation_finished():
			$NavigationAgent3D.target_position = rand_rect_pos()
		else:
			var dir = position.direction_to($NavigationAgent3D.get_next_path_position()).normalized()
			velocity.x = dir.x * SPEED
			velocity.z = dir.z * SPEED
			look_at(position - dir)

	move_and_slide()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		#Enemy collided with player
		collision_with_player.emit(self)

@export var health: float = 100.0


func take_damage(amount: float) -> void:
	health -= amount

	if health <= 0.0:
		queue_free()
