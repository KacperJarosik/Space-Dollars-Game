extends Node2D

@export var MainMenu : String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

@export var ShopCredit: String = "res://Scenes/ShopScene/credits.tscn" # 🛒

@onready var GameManager = get_node("/root/GameManager")

# 🟦 Przyciski UI
@onready var menu_button: Button = $UserInterface/BottomBox/MainMenuButton
@onready var back_button: Button = $UserInterface/BottomBox/BackButton

# 🟩 Przyciski sklepu
@onready var passive_button: Button = $"UserInterface/Passive Upgrade/Button"
@onready var boosts_button: Button = $"UserInterface/Boosts/Button"
@onready var click_button: Button = $"UserInterface/Click Upgrade/Button"

# 🟩 Ścieżki do scen
const COMMON_SCENE_PATH := "res://Scenes/ShopScene/common.tscn"
const BOOSTS_SCENE_PATH  := "res://Scenes/ShopScene/boosts_scene.tscn"
const CLICK_SCENE_PATH   := "res://Scenes/ShopScene/click.tscn"

@onready var current_currency_label: Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var per_secound_currency_label: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

@onready var x2money_timeout: Button = $UserInterface/Upgrades/Click1/Button
@onready var x2money_permament: Button = $UserInterface/Upgrades/Click2/Button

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
	x2money_timeout.pressed.connect(GameManager.activate_money_x2)
	x2money_permament.pressed.connect(_permament_money_x2)

func _process(_delta: float) -> void:
	_update_user_interface()

func _permament_money_x2() -> void:
	if GameManager.diamonds >= 1000:
		GameManager.permament_money_x2 = 2
		GameManager.diamonds -= 1000
		GameManager._update_total_dps()
func format_number(value: float) -> String:
	var suffixes = ["", "k", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc"]
	var suffix_index = 0
	while value >= 1000.0 and suffix_index < suffixes.size() - 1:
		value /= 1000.0
		suffix_index += 1
	# Jeśli liczba jest mała (bez suffixu), pokazujemy jedno miejsce po przecinku
	if suffix_index == 0:
		return str(snapped(value, 0.1))
	# Dla dużych liczb (z literkami) pokazujemy dwa miejsca po przecinku (np. 1.25M)
	return str(snapped(value, 0.01)) + suffixes[suffix_index]

func _update_user_interface() -> void:
	if not GameManager:
		return
	# --- TopBar ---
	if current_currency_label:
		current_currency_label.text = format_number(GameManager.coins) + " $"
		per_secound_currency_label.text = format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"
	if GameManager.permament_money_x2 == 2:
		x2money_timeout.disabled = true
		x2money_permament.disabled = true
	elif GameManager.is_money_x2_active == true:
		x2money_timeout.disabled = true
	else:
		x2money_timeout.disabled = false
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


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var shop_scene = load(ShopCredit)
			
			if shop_scene:
				get_tree().change_scene_to_packed(shop_scene)
				print("transition to shop")
			
