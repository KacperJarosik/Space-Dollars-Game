extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

# 🟦 Przyciski UI
@onready var menu_button: Button = $UserInterface/TopBar/MenuButton
@onready var back_button: Button = $UserInterface/BottomBar/Back

# 🟩 Przyciski sklepu
@onready var passive_button: Button = $"UserInterface/Passive Upgrade/Button"
@onready var boosts_button: Button = $"UserInterface/Boosts/Button"
@onready var click_button: Button = $"UserInterface/Click Upgrade/Button"

# 🟩 Ścieżki do scen
const COMMON_SCENE_PATH := "res://Scenes/ShopScene/common.tscn"
const BOOSTS_SCENE_PATH  := "res://Scenes/ShopScene/boosts_scene.tscn"
const CLICK_SCENE_PATH   := "res://Scenes/ShopScene/click.tscn"


func _ready() -> void:
	print("✅ Shop scene initialized.")

	# Połączenia przycisków nawigacyjnych
	menu_button.pressed.connect(_on_menu_button_pressed)
	back_button.pressed.connect(_on_back_button_pressed)

	# Połączenia przycisków sklepu
	passive_button.pressed.connect(_on_passive_button_pressed)
	boosts_button.pressed.connect(_on_boosts_button_pressed)
	click_button.pressed.connect(_on_click_button_pressed)
	boosts_button.disabled = true


# --- Przejście do Menu ---
func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene := load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

# --- Przejście Back ---
func _on_back_button_pressed() -> void:
	AudioManager.play_menu_close()
	var main_scene := load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)

# --- Passive Upgrade ---
func _on_passive_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(COMMON_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)

# --- Boosts ---
func _on_boosts_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(BOOSTS_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)
	return

# --- Click Upgrade ---
func _on_click_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(CLICK_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)
