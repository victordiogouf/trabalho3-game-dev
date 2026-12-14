extends Node

var playerturn:bool
var enemyturn:bool

var win = false

@onready var skill_1: Button = $ui/PanelContainer/MarginContainer/Attack/Skill1
@onready var skill_2: Button = $ui/PanelContainer/MarginContainer/Attack/Skill2
@onready var skill_3: Button = $ui/PanelContainer/MarginContainer/Attack/Skill3
@onready var skill_4: Button = $ui/PanelContainer/MarginContainer/Attack/Skill4
@onready var player_label: Label3D = $player/hp_mp
@onready var enemy_label: Label3D = $Enemy/hp_mp

func update_label(player: bool) -> void:
	if player:
		player_label.text = "Player\n"
		if GameState.player.hp>0:
			player_label.text += "HP " + str(GameState.player.hp)+"/"+str(GameState.player.max_hp())
		else: 
			player_label.text += "HP " + str(0)+"/"+str(GameState.player.max_hp())
		if GameState.player.mp>0:
			player_label.text += "\nMP " + str(GameState.player.mp)+"/"+str(GameState.player.max_mp())
		else: 
			player_label.text += "MP " + str(0)+"/"+str(GameState.player.max_mp())
	else:
		enemy_label.text = "Enemy\n"
		if GameState.collided_enemy.hp>0:
			enemy_label.text += "HP " + str(GameState.collided_enemy.hp)+"/"+str(GameState.collided_enemy.max_hp())
		else:
			enemy_label.text += "HP " + str(0)+"/"+str(GameState.collided_enemy.max_hp())
		if GameState.collided_enemy.mp>0:
			enemy_label.text += "\nMP " + str(GameState.collided_enemy.mp)+"/"+str(GameState.collided_enemy.max_mp())
		else:
			enemy_label.text += "\nMP " + str(0)+"/"+str(GameState.collided_enemy.max_mp())

func _ready() -> void:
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
	if win:
		return
	if GameState.player.mp<=0:
		GameState.player.mp = 0
	update_label(true)
	update_label(false)
	if GameState.collided_enemy.hp <= 0:
		win = true
		if GameState.collided_enemy.name == "Boss":
			$"Enemy/boss/T-Pose/AnimationPlayer".current_animation = "Mutant Dying/mixamo_com"
			$"Enemy/boss/T-Pose/AnimationPlayer".play()
		else:
			$"Enemy/inimigo/T-Pose/AnimationPlayer".current_animation = "Dying/mixamo_com"
			$"Enemy/inimigo/T-Pose/AnimationPlayer".play()
		if GameState.last_scene:
			GameState.returning_from_battle = true
			var r = GameState.collided_enemy.defeat_reward()
			GameState.player.level += r
			GameState.player.hp = GameState.player.max_hp()
			GameState.player.mp = GameState.player.max_mp()
			$ui/Info.text = "Player Ganhou! Reward: " + str(r) + " levels"
			
			await get_tree().create_timer(7).timeout
			if GameState.collided_enemy.name == "Boss":
				get_tree().change_scene_to_file("res://ui/credits/créditos.tscn")
			else:
				get_tree().change_scene_to_file("res://main/fase.tscn")
		else:
			$ui/Info.text = "Player ganhou!"
			await get_tree().create_timer(7).timeout
			if GameState.collided_enemy.name == "Boss":
				get_tree().change_scene_to_file("res://ui/credits/créditos.tscn")
		return
	if GameState.player.hp<=0:
		win = true
		$ui/Info.text = "Player Perdeu!"
		$"player/T-Pose/AnimationPlayer".current_animation = "Dying/mixamo_com"
		$"player/T-Pose/AnimationPlayer".play()
		await get_tree().create_timer(7).timeout
		get_tree().change_scene_to_file("res://ui/death/tela_morte.tscn")
		return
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
