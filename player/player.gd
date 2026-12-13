extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@export var disable_movement := false
func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	if disable_movement:
		return
	if Input.is_action_pressed("ui_up"):
		print("SETA PARA CIMA")
		velocity.z = SPEED
	elif Input.is_action_pressed("ui_down"):
		print("SETA PARA BAIXO")
		velocity.z = -SPEED
	else:
		velocity.z = 0

	if Input.is_action_pressed("ui_left"):
		velocity.x = -SPEED
	elif Input.is_action_pressed("ui_right"):
		velocity.x = SPEED
	else:
		velocity.x = 0

	move_and_slide()
