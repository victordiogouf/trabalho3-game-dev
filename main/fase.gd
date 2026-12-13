extends Node3D

@onready var enemy_area_inimigo: EnemyArea = $"EnemyArea(inimigo)"
@onready var enemy_area_boss: EnemyArea = $"EnemyArea(boss)"

var collision = true

func _ready() -> void:
	if GameState.returning_from_battle:
		$player.position = GameState.last_player_pos
		collision = false
		await get_tree().create_timer(5).timeout
		collision = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func on_enemy_collision(enemy: Node) -> void:
	if not collision:
		return
	collision = false
	GameState.collided_enemy = enemy.data
	GameState.last_player_pos = $player.position
	GameState.last_scene = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	enemy.queue_free.call_deferred()
	get_tree().change_scene_to_file.call_deferred("res://battle/battle.tscn")

func _on_enemies_ready(enemies: Array[Node]) -> void:
	for enemy in enemies:
		enemy.connect("collision_with_player", on_enemy_collision)	
