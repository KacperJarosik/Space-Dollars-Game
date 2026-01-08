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
# 0: Orbital Finger
	if GameManager.CLICK_UPGRADES[0].is_bought:
		OrbitalFinger_Button.text = "MAX"
		OrbitalFinger_Button.disabled = true
		OrbitalFinger_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		OrbitalFinger_Description.text = "+1% of DPS to click"
	else:
		var cost0 = GameManager.CLICK_UPGRADES[0].base_cost
		OrbitalFinger_Button.text = format_number(cost0) + " 💰"
		OrbitalFinger_Button.disabled = false
		OrbitalFinger_Description.text = "+1% of DPS to click"
		OrbitalFinger_Description.remove_theme_color_override("font_color")
	# 1: Lunar Tap
	if GameManager.CLICK_UPGRADES[1].is_bought:
		LunarTap_Button.text = "MAX"
		LunarTap_Button.disabled = true
		LunarTap_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		LunarTap_Description.text = "+1% of DPS to click" # Zmień opis jeśli inny
	else:
		var cost1 = GameManager.CLICK_UPGRADES[1].base_cost
		LunarTap_Button.text = format_number(cost1) + " 💰"
		LunarTap_Button.disabled = false
		LunarTap_Description.text = "+1% of DPS to click"
		LunarTap_Description.remove_theme_color_override("font_color")
	# 2: Finger of Space
	if GameManager.CLICK_UPGRADES[2].is_bought:
		FingerOfSpace_Button.text = "MAX"
		FingerOfSpace_Button.disabled = true
		FingerOfSpace_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		FingerOfSpace_Description.text = "+1% of DPS to click"
	else:
		var cost2 = GameManager.CLICK_UPGRADES[2].base_cost
		FingerOfSpace_Button.text = format_number(cost2) + " 💰"
		FingerOfSpace_Button.disabled = false
		FingerOfSpace_Description.text = "+1% of DPS to click"
		FingerOfSpace_Description.remove_theme_color_override("font_color")
	# 3: Cosmic Luck Finger
	if GameManager.CLICK_UPGRADES[3].is_bought:
		CosmicLuckFinger_Button.text = "MAX"
		CosmicLuckFinger_Button.disabled = true
		CosmicLuckFinger_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		CosmicLuckFinger_Description.text = "+1% of DPS to click"
	else:
		var cost3 = GameManager.CLICK_UPGRADES[3].base_cost
		CosmicLuckFinger_Button.text = format_number(cost3) + " 💰"
		CosmicLuckFinger_Button.disabled = false
		CosmicLuckFinger_Description.text = "+1% of DPS to click"
		CosmicLuckFinger_Description.remove_theme_color_override("font_color")
	# 4: Stellar Riches Finger
	if GameManager.CLICK_UPGRADES[4].is_bought:
		StellarRichesFinger_Button.text = "MAX"
		StellarRichesFinger_Button.disabled = true
		StellarRichesFinger_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		StellarRichesFinger_Description.text = "+1% of DPS to click"
	else:
		var cost4 = GameManager.CLICK_UPGRADES[4].base_cost
		StellarRichesFinger_Button.text = format_number(cost4) + " 💰"
		StellarRichesFinger_Button.disabled = false
		StellarRichesFinger_Description.text = "+1% of DPS to click"
		StellarRichesFinger_Description.remove_theme_color_override("font_color")
	# 5: Touch of Planetary Fortune
	if GameManager.CLICK_UPGRADES[5].is_bought:
		TouchOfPlanetaryFortune_Button.text = "MAX"
		TouchOfPlanetaryFortune_Button.disabled = true
		TouchOfPlanetaryFortune_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		TouchOfPlanetaryFortune_Description.text = "+1% of DPS to click"
	else:
		var cost5 = GameManager.CLICK_UPGRADES[5].base_cost
		TouchOfPlanetaryFortune_Button.text = format_number(cost5) + " 💰"
		TouchOfPlanetaryFortune_Button.disabled = false
		TouchOfPlanetaryFortune_Description.text = "+1% of DPS to click"
		TouchOfPlanetaryFortune_Description.remove_theme_color_override("font_color")
	# 6: Touch of Alien Technology
	if GameManager.CLICK_UPGRADES[6].is_bought:
		TouchOfAlienTechnology_Button.text = "MAX"
		TouchOfAlienTechnology_Button.disabled = true
		TouchOfAlienTechnology_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		TouchOfAlienTechnology_Description.text = "+1% of DPS to click"
	else:
		var cost6 = GameManager.CLICK_UPGRADES[6].base_cost
		TouchOfAlienTechnology_Button.text = format_number(cost6) + " 💰"
		TouchOfAlienTechnology_Button.disabled = false
		TouchOfAlienTechnology_Description.text = "+1% of DPS to click"
		TouchOfAlienTechnology_Description.remove_theme_color_override("font_color")
	# 7: Galactic Gold Press
	if GameManager.CLICK_UPGRADES[7].is_bought:
		GalacticGoldPress_Button.text = "MAX"
		GalacticGoldPress_Button.disabled = true
		GalacticGoldPress_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		GalacticGoldPress_Description.text = "+1% of DPS to click"
	else:
		var cost7 = GameManager.CLICK_UPGRADES[7].base_cost
		GalacticGoldPress_Button.text = format_number(cost7) + " 💰"
		GalacticGoldPress_Button.disabled = false
		GalacticGoldPress_Description.text = "+1% of DPS to click"
		GalacticGoldPress_Description.remove_theme_color_override("font_color")
	# 8: Touch of Universal Fortune
	if GameManager.CLICK_UPGRADES[8].is_bought:
		TouchOfUniversalFortune_Button.text = "MAX"
		TouchOfUniversalFortune_Button.disabled = true
		TouchOfUniversalFortune_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		TouchOfUniversalFortune_Description.text = "+1% of DPS to click"
	else:
		var cost8 = GameManager.CLICK_UPGRADES[8].base_cost
		TouchOfUniversalFortune_Button.text = format_number(cost8) + " 💰"
		TouchOfUniversalFortune_Button.disabled = false
		TouchOfUniversalFortune_Description.text = "+1% of DPS to click"
		TouchOfUniversalFortune_Description.remove_theme_color_override("font_color")
	# 9: Finger of Time and Space
	if GameManager.CLICK_UPGRADES[9].is_bought:
		FingerOfTimeAndSpace_Button.text = "MAX"
		FingerOfTimeAndSpace_Button.disabled = true
		FingerOfTimeAndSpace_Description.add_theme_color_override("font_color", Color.DARK_GRAY)
		FingerOfTimeAndSpace_Description.text = "+1% of DPS to click"
	else:
		var cost9 = GameManager.CLICK_UPGRADES[9].base_cost
		FingerOfTimeAndSpace_Button.text = format_number(cost9) + " 💰"
		FingerOfTimeAndSpace_Button.disabled = false
		FingerOfTimeAndSpace_Description.text = "+1% of DPS to click"
		FingerOfTimeAndSpace_Description.remove_theme_color_override("font_color")
	# --- TopBar ---
	if current_currency_label:
		current_currency_label.text = format_number(GameManager.coins) + " 💰"
	per_secound_currency_label.text = "💎 " + str(snapped(GameManager.diamonds, 1))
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
@onready var menu_button: Button = $UserInterface/TopBar/MenuButton
@onready var back_button: Button = $UserInterface/BottomBar/Back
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
@onready var per_secound_currency_label: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var shop_scene = load(ShopCredit)
			
			if shop_scene:
				get_tree().change_scene_to_packed(shop_scene)
				print("transition to shop")
