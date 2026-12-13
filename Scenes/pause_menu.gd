extends CanvasLayer

@onready var continue_button: Button = $Panel/VBoxContainer/ContinueButton
@onready var menu_button: Button = $Panel/VBoxContainer/MenuButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	visible = false

	continue_button.pressed.connect(_on_continue_pressed)
	menu_button.pressed.connect(_on_menu_pressed)


func _unhandled_input(event: InputEvent) -> void:
	var game_over = get_tree().current_scene.get_node_or_null("GameOver")

	if game_over and game_over.visible:
		return

	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			_resume_game()
		else:
			_pause_game()

		get_viewport().set_input_as_handled()


func _pause_game() -> void:
	visible = true
	get_tree().paused = true


func _resume_game() -> void:
	get_tree().paused = false
	visible = false


func _on_continue_pressed() -> void:
	_resume_game()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/menu.tscn")
