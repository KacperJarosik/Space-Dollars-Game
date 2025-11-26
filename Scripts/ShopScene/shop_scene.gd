extends Node2D

@onready var passive_income_price: Label = $"UserInterface/Labels/Passicve Income Price"
@onready var money_x2_price: Label = $"UserInterface/Labels/2x money Price"
@onready var moon_upgrade_price: Label = $"UserInterface/Labels/Moon upgrade Price"
@onready var satelite_price: Label = $"UserInterface/Labels/Satelite Price"

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

@onready var GameManager = get_node("/root/GameManager")
@onready var menu_button: Button = $UserInterface/TopBar/MenuButton
@onready var back: Button = $UserInterface/BottomBar/Back
@onready var current_currency_label: Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var per_secound_currency_label: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

# 🟡 Ulepszenia
@onready var passive_money_upgrade: HBoxContainer = $"UserInterface/Passive Money Upgrade"
@onready var money_x_2: HBoxContainer = $"UserInterface/Money x2"
@onready var moon_upgrade: HBoxContainer = $"UserInterface/Moon Upgrade"
@onready var satelite: HBoxContainer = $"UserInterface/Satelite"

# Ceny ulepszeń
#var passive_income_cost: int = 1
#var money_x2_cost: int = 1
#var moon_upgrade_cost: int = 100

func _ready() -> void:
	print("✅ Shop scene initialized.")
	
	# 🟢 Połączenia przycisków
	menu_button.pressed.connect(_on_menu_button_pressed)
	back.pressed.connect(_on_back_button_pressed)

	# 🟢 Połączenie z GameManagerem
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)
		GameManager.diamonds_changed.connect(_on_coins_changed) # żeby UI aktualizowało się po diamencikach

	# 🟢 Obsługa przycisków ulepszeń
	if passive_money_upgrade.has_node("Button"):
		passive_money_upgrade.get_node("Button").pressed.connect(_on_passive_money_upgrade_pressed)
	if money_x_2.has_node("Button"):
		money_x_2.get_node("Button").pressed.connect(_on_money_x2_pressed)
	if moon_upgrade.has_node("Button"):
		moon_upgrade.get_node("Button").pressed.connect(_on_moon_upgrade_pressed)
	if satelite.has_node("Button"):
		satelite.get_node("Button").pressed.connect(_on_satelite_pressed)

	_update_user_interface()


# --- Aktualizacja UI ---
func _update_user_interface() -> void:
	if not GameManager:
		return

	current_currency_label.text = "💰 " + str(snapped(GameManager.coins, 0.1))
	per_secound_currency_label.text = "💎 " + str(snapped(GameManager.diamonds, 1))

	passive_income_price.text = str(GameManager.passive_income_cost) + " 💎"
	money_x2_price.text = str(GameManager.money_x2_cost) + " 💎"
	moon_upgrade_price.text = str(GameManager.moon_upgrade_cost) + "💰"
	satelite_price.text = str(GameManager.get_building_cost(0)) + "💰"

# --- Obsługa przycisków ---
func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

func _on_back_button_pressed() -> void:
	AudioManager.play_menu_close()
	var main_scene = load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)


# --- Passive Money Upgrade ---
func _on_passive_money_upgrade_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	GameManager.upgrade_passive_income()
	_update_user_interface()

# --- Passive Money Upgrade ---
func _on_satelite_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	GameManager.buy_building(0)
	_update_user_interface()

# --- Money x2 ---
func _on_money_x2_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	GameManager.activate_money_x2()
	_update_user_interface()


# --- Moon Upgrade ---
func _on_moon_upgrade_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	GameManager.upgrade_moon_click()
	_update_user_interface()

# --- Obsługa zmian monet i diamentów ---
func _on_coins_changed(_value: float) -> void:
	_update_user_interface()
