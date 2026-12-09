extends Label

var container := VBoxContainer.new()
var fonte: Font

func _ready() -> void:
	# Pega a fonte BlackOpsOne que você já colocou no Label
	fonte = get_theme_font("font")
	text = "" # Limpa o texto do Label base
	
	# Configura o container que vai segurar todos os blocos
	container.size.x = 1152
	container.position = Vector2(0, 660)
	container.add_theme_constant_override("separation", 6)
	get_parent().add_child.call_deferred(container)
	
	# Monta os créditos com cores e tamanhos diferentes:
	add_linha("SANDRA: REVENGEANCE", 64, Color("#738c69"))
	add_linha("DCC148-2026.3 - Desenvolvimento de Jogos", 24, Color.WHITE)
	add_espaco(110)
	
	add_linha("EQUIPE DE DESENVOLVIMENTO", 30, Color("#738c69"))
	add_espaco(16)
	
	add_linha("GAME DESIGNER & LEVEL DESIGN", 24, Color("#8fa389"))
	add_linha("Henry Pancini de Paula", 24, Color.WHITE)
	add_linha("Matrícula: 202428023", 22, Color("#cccccc"))
	add_espaco(20)
	
	add_linha("PROGRAMAÇÃO & TRILHA SONORA", 24, Color("#8fa389"))
	add_linha("Pedro Alvim de Oliveira", 24, Color.WHITE)
	add_linha("Matrícula: 202465074AC", 22, Color("#cccccc"))
	add_espaco(20)
	
	add_linha("PROGRAMAÇÃO", 24, Color("#8fa389"))
	add_linha("Victor Araújo Diogo", 24, Color.WHITE)
	add_linha("Matrícula: 202265197C", 22, Color("#cccccc"))
	add_espaco(40)
	
	add_linha("ORIENTAÇÃO", 30, Color("#738c69"))
	add_linha("Prof. Marcelo Caniato Renhe", 24, Color.WHITE)
	add_linha("DCC148 - Desenvolvimento de Jogos", 22, Color("#cccccc"))
	add_espaco(40)
	
	add_linha("FERRAMENTAS & RECURSOS", 30, Color("#738c69"))
	add_linha("Engine: Godot Engine 4", 24, Color.WHITE)
	add_linha("Modelagem 3D: Blender", 24, Color.WHITE)
	add_linha("Animações: Mixamo", 24, Color.WHITE)
	add_linha("Fonte: Black Ops One (Owen Earl)", 24, Color.WHITE)
	add_espaco(40)
	
	add_linha("CRÉDITOS DE MODELOS 3D (CC-BY-4.0)", 30, Color("#738c69"))
	add_linha('"Segmented lowpoly base female PS1 style"', 24, Color.WHITE)
	add_linha("por BitHack (Sketchfab)", 24, Color.WHITE)
	add_linha("Licença: CC-BY-4.0", 22, Color("#cccccc"))
	add_espaco(60)
	
	add_linha("Obrigado por jogar!", 32, Color("#738c69"))

func add_linha(texto: String, tamanho: int, cor: Color) -> void:
	var lbl := Label.new()
	lbl.text = texto
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if fonte:
		lbl.add_theme_font_override("font", fonte)
	lbl.add_theme_font_size_override("font_size", tamanho)
	lbl.add_theme_color_override("font_color", cor)
	container.add_child(lbl)

func add_espaco(altura: int) -> void:
	var esp := Control.new()
	esp.custom_minimum_size.y = altura
	container.add_child(esp)

func _process(delta: float) -> void:
	container.position.y -= 65.0 * delta
	if container.position.y < -container.size.y:
		container.position.y = 660
