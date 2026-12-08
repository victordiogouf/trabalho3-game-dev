extends RichTextLabel

func _ready() -> void:
	anchor_left = 0.0
	anchor_top = 0.0
	anchor_right = 0.0
	anchor_bottom = 0.0
	
	bbcode_enabled = true
	fit_content = false
	scroll_active = false
	
	size = Vector2(1152, 2400)
	position = Vector2(0, 660)
	
	text = """[center][font_size=64][color=#738c69]SANDRA: REVENGEANCE[/color][/font_size]
DCC148-2026.3 - Desenvolvimento de Jogos






[color=#738c69]EQUIPE DE DESENVOLVIMENTO[/color]

[color=#8fa389]GAME DESIGNER & LEVEL DESIGN[/color]
Henry Pancini de Paula
Matrícula: 202428023

[color=#8fa389]PROGRAMAÇÃO & TRILHA SONORA[/color]
Pedro Alvim de Oliveira
Matrícula: 202465074AC

[color=#8fa389]PROGRAMAÇÃO[/color]
Victor Araújo Diogo
Matrícula: 202265197C


[color=#738c69]ORIENTAÇÃO[/color]
Prof. Marcelo Caniato Renhe
DCC148 - Desenvolvimento de Jogos


[color=#738c69]FERRAMENTAS & RECURSOS[/color]
Engine: Godot Engine 4
Modelagem 3D: Blender
Animações: Mixamo
Fonte: Black Ops One (Owen Earl)


[color=#738c69]CRÉDITOS DE MODELOS 3D (CC-BY-4.0)[/color]
"Segmented lowpoly base female PS1 style"
por BitHack (Sketchfab)
Licença: CC-BY-4.0


Obrigado por jogar![/center]"""

func _process(delta: float) -> void:
	position.y -= 60.0 * delta
	if position.y < -1950:
		position.y = 660
