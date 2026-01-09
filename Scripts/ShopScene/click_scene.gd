extends Node2D

@export var ShopCredit: String = "res://Scenes/ShopScene/credits.tscn" # 🛒

func _ready() -> void:
	print("✅ Shop scene initialized.")

	# Połączenia przycisków nawigacyjnych
	menu_button.pressed.connect(_on_menu_button_pressed)
	back_button.pressed.connect(_on_back_button_pressed)

	# Połączenia przycisków sklepu
	passive_button.pressed.connect(_on_passive_button_pressed)
	boosts_button.pressed.connect(_on_boosts_button_pressed)
	click_button.pressed.connect(_on_click_button_pressed)
	click_button.disabled = true
	
	# Połączenie przycisków ulepszeń
	OrbitalFinger_Button.pressed.connect(_upgrade.bind(0))
	LunarTap_Button.pressed.connect(_upgrade.bind(1))
	FingerOfSpace_Button.pressed.connect(_upgrade.bind(2))
	CosmicLuckFinger_Button.pressed.connect(_upgrade.bind(3))
	StellarRichesFinger_Button.pressed.connect(_upgrade.bind(4))
	TouchOfPlanetaryFortune_Button.pressed.connect(_upgrade.bind(5))
	TouchOfAlienTechnology_Button.pressed.connect(_upgrade.bind(6))
	GalacticGoldPress_Button.pressed.connect(_upgrade.bind(7))
	TouchOfUniversalFortune_Button.pressed.connect(_upgrade.bind(8))
	FingerOfTimeAndSpace_Button.pressed.connect(_upgrade.bind(9))

func _process(_delta: float) -> void:
	_update_user_interface()

func _upgrade(value: int) -> void:
	var cost = GameManager.CLICK_UPGRADES[value].base_cost
	if cost < GameManager.coins and GameManager.CLICK_UPGRADES[value].is_bought == false:
		GameManager.coins -= cost
		GameManager.CLICK_UPGRADES[value].is_bought = true
	return
# ================================== AKTUALIZACJA UI ===============================================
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

	# Loop through all click upgrades instead of repeating code 10x
	var buttons = [
		OrbitalFinger_Button, LunarTap_Button, FingerOfSpace_Button, CosmicLuckFinger_Button,
		StellarRichesFinger_Button, TouchOfPlanetaryFortune_Button, TouchOfAlienTechnology_Button,
		GalacticGoldPress_Button, TouchOfUniversalFortune_Button, FingerOfTimeAndSpace_Button
	]
	var descriptions = [
		OrbitalFinger_Description, LunarTap_Description, FingerOfSpace_Description, CosmicLuckFinger_Description,
		StellarRichesFinger_Description, TouchOfPlanetaryFortune_Description, TouchOfAlienTechnology_Description,
		GalacticGoldPress_Description, TouchOfUniversalFortune_Description, FingerOfTimeAndSpace_Description
	]

	for i in range(GameManager.CLICK_UPGRADES.size()):
		var upgrade = GameManager.CLICK_UPGRADES[i]
		var btn = buttons[i]
		var desc = descriptions[i]
		
		if upgrade.is_bought:
			btn.text = "MAX"
			btn.disabled = true
			desc.add_theme_color_override("font_color", Color.DARK_GRAY)
		else:
			btn.text = format_number(upgrade.base_cost) + " $"
			btn.disabled = GameManager.coins < upgrade.base_cost  # disables if not enough money
			desc.remove_theme_color_override("font_color")
		
		# optional: description text (same for all)
		desc.text = "+1% of DPS to click"

	# --- TopBar ---
	if current_currency_label:
		current_currency_label.text = format_number(GameManager.coins) + " $"
		PerSecoundCurrencyLabel.text = format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"

# ==================================================================================================

# ======================================= PRZYCISKI NAWIGACYJNE ====================================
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
	var scene := load(PASSIVE_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)

# --- Boosts ---
func _on_boosts_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(BOOSTS_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)

# --- Click Upgrade ---
func _on_click_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(CLICK_SCENE_PATH)
	if scene:
		get_tree().change_scene_to_packed(scene)
# ==================================================================================================

# ======================================= ZMIENNE ====================================
@onready var GameManager = get_node("/root/GameManager")
@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"
# 🟦 Przyciski UI
@onready var menu_button: Button = $UserInterface/BottomBox/MainMenuButton
@onready var back_button: Button = $UserInterface/BottomBox/BackButton
# 🟩 Przyciski sklepu
@onready var passive_button: Button = $"UserInterface/Passive Upgrade/Button"
@onready var boosts_button: Button = $"UserInterface/Boosts/Button"
@onready var click_button: Button = $"UserInterface/Click Upgrade/Button"
# 🟩 Ścieżki do scen
const PASSIVE_SCENE_PATH := "res://Scenes/ShopScene/common.tscn"
const BOOSTS_SCENE_PATH  := "res://Scenes/ShopScene/boosts_scene.tscn"
const CLICK_SCENE_PATH   := "res://Scenes/ShopScene/click.tscn"

# Orbital Finger
@onready var OrbitalFinger_Button: Button = $"UserInterface/Upgrades/Orbital Finger/Upgrade/Button"
@onready var OrbitalFinger_Description: Label = $"UserInterface/Upgrades/Orbital Finger/Description"
# Lunar Tap
@onready var LunarTap_Button: Button = $"UserInterface/Upgrades/Lunar Tap/Upgrade/Button"
@onready var LunarTap_Description: Label = $"UserInterface/Upgrades/Lunar Tap/Description"
# Finger of Space
@onready var FingerOfSpace_Button: Button = $"UserInterface/Upgrades/Finger of Space/Upgrade/Button"
@onready var FingerOfSpace_Description: Label = $"UserInterface/Upgrades/Finger of Space/Description"
# Cosmic Luck Finger
@onready var CosmicLuckFinger_Button: Button = $"UserInterface/Upgrades/Cosmic Luck Finger/Upgrade/Button"
@onready var CosmicLuckFinger_Description: Label = $"UserInterface/Upgrades/Cosmic Luck Finger/Description"
# Stellar Riches Finger
@onready var StellarRichesFinger_Button: Button = $"UserInterface/Upgrades/Stellar Riches Finger/Upgrade/Button"
@onready var StellarRichesFinger_Description: Label = $"UserInterface/Upgrades/Stellar Riches Finger/Description"
# Touch of Planetary Fortune
@onready var TouchOfPlanetaryFortune_Button: Button = $"UserInterface/Upgrades/Touch of Planetary Fortune/Upgrade/Button"
@onready var TouchOfPlanetaryFortune_Description: Label = $"UserInterface/Upgrades/Touch of Planetary Fortune/Description"
# Touch of Alien Technology
@onready var TouchOfAlienTechnology_Button: Button = $"UserInterface/Upgrades/Touch of Alien Technology/Upgrade/Button"
@onready var TouchOfAlienTechnology_Description: Label = $"UserInterface/Upgrades/Touch of Alien Technology/Description"
# Galactic Gold Press
@onready var GalacticGoldPress_Button: Button = $"UserInterface/Upgrades/Galactic Gold Press/Upgrade/Button"
@onready var GalacticGoldPress_Description: Label = $"UserInterface/Upgrades/Galactic Gold Press/Description"
# Touch of Universal Fortune
@onready var TouchOfUniversalFortune_Button: Button = $"UserInterface/Upgrades/Touch of Universal Fortune/Upgrade/Button"
@onready var TouchOfUniversalFortune_Description: Label = $"UserInterface/Upgrades/Touch of Universal Fortune/Description"
# Finger of Time and Space
@onready var FingerOfTimeAndSpace_Button: Button = $"UserInterface/Upgrades/Finger of Time ond Space/Upgrade/Button"
@onready var FingerOfTimeAndSpace_Description: Label = $"UserInterface/Upgrades/Finger of Time ond Space/Description"
#topbar
@onready var current_currency_label: Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var PerSecoundCurrencyLabel: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var shop_scene = load(ShopCredit)
			
			if shop_scene:
				get_tree().change_scene_to_packed(shop_scene)
				print("transition to shop")
