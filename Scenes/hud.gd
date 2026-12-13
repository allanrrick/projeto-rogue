
extends CanvasLayer

@onready var player = $"../Player"
@onready var barra_vida = $"../Player/ProgressBar"
@onready var upgrade_list: HBoxContainer = $UpgradeList

const ICON_SIZE = Vector2(32, 32)


func _ready() -> void:
	barra_vida.max_value = player.vida_maxima
	barra_vida.value = player.vida_atual

	player.vida_alterada.connect(atualizar_vida)
	player.upgrade_adquirido.connect(atualizar_melhorias)

	atualizar_melhorias()


func atualizar_vida(nova_vida: int) -> void:
	barra_vida.value = nova_vida


func atualizar_melhorias() -> void:
	for child in upgrade_list.get_children():
		child.queue_free()

	var melhorias_exibidas = {}

	for upgrade in player.collected_upgrades:
		if not UpgradeDb.UPGRADES.has(upgrade):
			continue

		var dados = UpgradeDb.UPGRADES[upgrade]

		if dados["type"] == "item":
			continue

		var nome = dados["display_name"]

		# Guarda o último nível adquirido de cada melhoria.
		melhorias_exibidas[nome] = {
			"icon": dados["icon"],
			"level": dados["level"]
		}

	for nome in melhorias_exibidas:
		var dados = melhorias_exibidas[nome]

		var container = Control.new()
		container.custom_minimum_size = ICON_SIZE
		upgrade_list.add_child(container)

		var icone = TextureRect.new()
		icone.texture = load(dados["icon"])
		icone.position = Vector2.ZERO
		icone.size = ICON_SIZE
		icone.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icone.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		container.add_child(icone)

		var contador = Label.new()
		contador.text = dados["level"].replace("Level: ", "")
		contador.position = Vector2(20, 17)
		contador.add_theme_font_size_override("font_size", 12)
		contador.add_theme_color_override("font_color", Color.WHITE)
		contador.add_theme_color_override("font_shadow_color", Color.BLACK)
		contador.add_theme_constant_override("shadow_offset_x", 1)
		contador.add_theme_constant_override("shadow_offset_y", 1)
		container.add_child(contador)
