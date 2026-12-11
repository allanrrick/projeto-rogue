extends CanvasLayer
@onready var message_label: Label = $Screen/CenterContainer/Panel/VBoxContainer/MessageLabel
@onready var restart_button: Button = $Screen/CenterContainer/Panel/VBoxContainer/RestartButton
@onready var menu_button: Button = $Screen/CenterContainer/Panel/VBoxContainer/MenuButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false

	restart_button.pressed.connect(_on_restart_pressed)
	menu_button.pressed.connect(_on_menu_pressed)


func show_victory() -> void:
	message_label.text = "Você conseguiu proteger a floresta do caos!"
	visible = true
	get_tree().paused = true


func show_defeat() -> void:
	message_label.text = "A floresta ainda tentará resistir, mesmo sem você..."
	visible = true
	get_tree().paused = true


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")