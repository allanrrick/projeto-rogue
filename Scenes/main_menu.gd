extends Control

signal start;

@export var ui: Control;
@export var main: Control;
@export var settings: Control;

@export var title: Label;
@export var subtitle: Label;

@export var menu_buttons: VBoxContainer;

@export var play_button: Button;
@export var settings_button: Button;
@export var quit_button: Button;

@export var fullscreen_check: CheckButton;
@export var vsync_check: CheckButton;

@export var settings_back: Button;

const SAVE_PATH := "user://settings.cfg";

const FADE_TIME := 0.50;

enum MenuPage {
	MAIN,
	SETTINGS
}

var current_page: MenuPage = MenuPage.MAIN;
var transition_locked := false;

var settings_data := {
	"fullscreen": true,
	"vsync": true
}

func _save_settings() -> void:
	var config := ConfigFile.new()
 
	for key in settings_data:
		config.set_value(
			"settings",
			key,
			settings_data[key]
		)
 
	config.save(SAVE_PATH)
	
func _load_settings() -> void:
	var config := ConfigFile.new()
 
	if config.load(SAVE_PATH) != OK:
		return
 
	for key in settings_data:
		settings_data[key] = config.get_value(
			"settings",
			key,
			settings_data[key]
		)

func _apply_settings() -> void:
	fullscreen_check.button_pressed = settings_data["fullscreen"]
	vsync_check.button_pressed = settings_data["vsync"]

func _on_fullscreen_toggled(enabled: bool) -> void:
	settings_data["fullscreen"] = enabled
 
	if enabled:
		DisplayServer.window_set_mode(
			DisplayServer.WINDOW_MODE_FULLSCREEN
		)
	else:
		DisplayServer.window_set_mode(
			DisplayServer.WINDOW_MODE_WINDOWED
		)
 
	_save_settings()
 
func _on_vsync_toggled(enabled: bool) -> void:
	settings_data["vsync"] = enabled
 
	if enabled:
		DisplayServer.window_set_vsync_mode(
			DisplayServer.VSYNC_ENABLED
		)
	else:
		DisplayServer.window_set_vsync_mode(
			DisplayServer.VSYNC_DISABLED
		)
 
	_save_settings()

func _setup_settings() -> void:
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	vsync_check.toggled.connect(_on_vsync_toggled)
 
