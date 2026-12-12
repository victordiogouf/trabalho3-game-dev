extends Node

var playerturn:bool
var enemyturn:bool

@onready var skill_1: Button = $ui/PanelContainer/MarginContainer/Attack/Skill1
@onready var skill_2: Button = $ui/PanelContainer/MarginContainer/Attack/Skill2
@onready var skill_3: Button = $ui/PanelContainer/MarginContainer/Attack/Skill3
@onready var skill_4: Button = $ui/PanelContainer/MarginContainer/Attack/Skill4
@onready var player_label: Label3D = $player/hp_mp
@onready var enemy_label: Label3D = $Enemy/hp_mp

func update_label(player: bool) -> void:
	if player:
		player_label.text = "Player\n"
		player_label.text += "HP " + str(GameState.player.hp)+"/"+str(GameState.player.max_hp())
		player_label.text += "\nMP " + str(GameState.player.mp)+"/"+str(GameState.player.max_mp())
	else:
		enemy_label.text = "Enemy\n"
		enemy_label.text += "HP " + str(GameState.collided_enemy.hp)+"/"+str(GameState.collided_enemy.max_hp())
		enemy_label.text += "\nMP " + str(GameState.collided_enemy.mp)+"/"+str(GameState.collided_enemy.max_mp())

func _ready() -> void:
	skill_1.text=GameState.player.skills[0].name
	skill_2.text=GameState.player.skills[1].name
	skill_3.text=GameState.player.skills[2].name
	skill_4.text=GameState.player.skills[3].name
	update_label(true)
	update_label(false)

	if GameState.collided_enemy.name == "Boss":
		$Enemy/boss.visible = true
		$Enemy/inimigo.visible = false
	else:
		$Enemy/boss.visible = false
		$Enemy/inimigo.visible = true
		
	if GameState.collided_enemy.agility()>GameState.player.agility():
		enemyturn=true
		playerturn=false
		await get_tree().create_timer(2.0).timeout
		$ui/Info.text="Enemy Turn"
	else:
		playerturn=true
		enemyturn=false
		await get_tree().create_timer(2.0).timeout
		$ui/Info.text="Player Turn"
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if GameState.player.mp<=0:
		GameState.player.mp = 0
	update_label(true)
	update_label(false)
	if GameState.collided_enemy.hp <= 0:
		if GameState.last_scene:
			get_tree().change_scene_to_node(GameState.last_scene)
		else:
			$ui/Info.text = "Player ganhou!"
		return
	if GameState.player.hp<=0:
		get_tree().change_scene_to_file("res://ui/death/tela_morte.tscn")
	if enemyturn:
		enemy_turn()
		

func enemy_turn() -> void:
	enemyturn = false
	$ui/Info.text="Enemy Turn"
	await get_tree().create_timer(5.0).timeout

	GameState.player.hp -= GameState.collided_enemy.strength() * 0.5

	playerturn = true
	$ui/Info.text="Player Turn"
func _on_attack_pressed() -> void:
	if playerturn:
		GameState.collided_enemy.hp-=GameState.player.strength()
		enemyturn=true
		playerturn=false
		


func _on_skill_1_pressed() -> void:
	var skill = GameState.player.skills[0]
	var enemy = GameState.collided_enemy
	var damage = GameState.player.skills[0].power/10

	var found_affinity = false

	for affinity in enemy.elemental_affinities:
		if skill.type == affinity.type:
			found_affinity = true

			if affinity.affinity == GameState.Affinity.weak:
				damage *= 2

			break
	if playerturn and GameState.player.mp>3 :
		enemy.hp -= damage
		GameState.player.mp -= 3
		enemyturn=true
		playerturn=false
		

func _on_skill_2_pressed() -> void:
	var skill = GameState.player.skills[1]
	var enemy = GameState.collided_enemy
	var damage = GameState.player.skills[1].power/10

	var found_affinity = false

	for affinity in enemy.elemental_affinities:
		if skill.type == affinity.type:
			found_affinity = true

			if affinity.affinity == GameState.Affinity.weak:
				damage *= 2

			break
	if playerturn and GameState.player.mp>4 :
		enemy.hp -= damage
		GameState.player.mp -= 4
		enemyturn=true
		playerturn=false
		


func _on_skill_3_pressed() -> void:
	var skill = GameState.player.skills[2]
	var enemy = GameState.collided_enemy
	var damage = GameState.player.skills[2].power/10

	var found_affinity = false

	for affinity in enemy.elemental_affinities:
		if skill.type == affinity.type:
			found_affinity = true

			if affinity.affinity == GameState.Affinity.weak:
				damage *= 2

			break
	if playerturn and GameState.player.mp>5:
		enemy.hp -= damage
		GameState.player.mp -= 5
		enemyturn=true
		playerturn=false

func _on_skill_4_pressed() -> void:
	var skill = GameState.player.skills[3]
	var enemy = GameState.collided_enemy
	var damage = GameState.player.skills[3].power/10

	var found_affinity = false

	for affinity in enemy.elemental_affinities:
		if skill.type == affinity.type:
			found_affinity = true

			if affinity.affinity == GameState.Affinity.weak:
				damage *= 2

			break
	if playerturn and GameState.player.mp>3:
		enemy.hp -= damage
		GameState.player.mp -= 3
		enemyturn=true
		playerturn=false
