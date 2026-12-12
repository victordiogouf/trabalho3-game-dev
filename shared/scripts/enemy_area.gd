class_name EnemyArea
extends Node

signal enemies_ready

@export var min_rect: Vector3
@export var max_rect: Vector3
@export var min_level: int
@export var max_level: int
@export var num_enemies: int
@export var enemy_scenes: Array[PackedScene]

func spawn_enemy() -> Node:
	var enemy = enemy_scenes.pick_random().instantiate()
	enemy.min_rect = min_rect
	enemy.max_rect = max_rect
	enemy.min_level = min_level
	enemy.max_level = max_level
	add_child(enemy)
	return enemy
	
func _ready() -> void:
	var enemies: Array[Node] = []
	
	for i in range(num_enemies):
		var enemy = spawn_enemy()
		enemies.append(enemy)
	
	enemies_ready.emit(enemies)
