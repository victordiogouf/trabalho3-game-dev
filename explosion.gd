
extends Node3D

@onready var mesh: MeshInstance3D = $MeshInstance3D
@onready var light: OmniLight3D = $OmniLight3D


func _ready() -> void:
	mesh.scale = Vector3.ONE * 0.1

	var tween := create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		mesh,
		"scale",
		Vector3.ONE * 5.0,
		0.3
	)

	tween.tween_property(
		light,
		"light_energy",
		0.0,
		0.3
	)

	tween.chain().tween_callback(queue_free)
