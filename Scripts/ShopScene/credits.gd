extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

# 🟦 Przyciski UI
@onready var menu_button: Button = $UserInterface/TopBar/MenuButton
@onready var back_button: Button = $UserInterface/BottomBar/Back

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Podłączenie sygnałów naciśnięcia przycisków
	if menu_button:
		menu_button.pressed.connect(_on_menu_button_pressed)
	
	if back_button:
		back_button.pressed.connect(_on_back_button_pressed)

# --- Przejście do Menu Głównego ---
func _on_menu_button_pressed() -> void:
	# Sprawdzamy, czy AudioManager istnieje (zabezpieczenie przed błędem)
	if AudioManager:
		AudioManager.play_menu_open()
		
	var next_scene := load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

# --- Przejście Back (Powrót do gry/sceny głównej) ---
func _on_back_button_pressed() -> void:
	if AudioManager:
		AudioManager.play_menu_close()
		
	var main_scene := load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
