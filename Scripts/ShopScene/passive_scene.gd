# common.tscn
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
	passive_button.disabled = true

	# połączenie przycisków ulepszeń
	Satelite_Button.pressed.connect(_upgrade.bind(0))
	Comet_Button.pressed.connect(_upgrade.bind(1))
	Spaceship_Button.pressed.connect(_upgrade.bind(2))
	SpaceStation_Button.pressed.connect(_upgrade.bind(3))
	Moon_Button.pressed.connect(_upgrade.bind(4))
	Alien_Button.pressed.connect(_upgrade.bind(5))
	Planet_Button.pressed.connect(_upgrade.bind(6))
	Star_Button.pressed.connect(_upgrade.bind(7))
	Galaxy_Button.pressed.connect(_upgrade.bind(8))
	Universe_Button.pressed.connect(_upgrade.bind(9))

func _process(_delta: float) -> void:
	_update_user_interface()
	
func _upgrade(value: int) -> void:
	var cost = GameManager.BUILDINGS[value].base_cost * (1 + GameManager.BUILDINGS[value].level * GameManager.BUILDING_COST_MULTIPLIER)
	if cost < GameManager.coins:
		GameManager.coins -= cost
		GameManager.BUILDINGS[value].level += 1
		GameManager.coins_per_click += GameManager.BUILDINGS[value].base_dps
		GameManager._update_total_dps()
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
	# 0: Satellite
	var sat_cost = GameManager.BUILDINGS[0].base_cost * (1 + GameManager.BUILDINGS[0].level * GameManager.BUILDING_COST_MULTIPLIER)
	var sat_dps = GameManager.BUILDINGS[0].base_dps
	Satelite_Button.text = format_number(sat_cost) + " 💰"
	Satelite_Description.text = format_number(sat_dps) + " 💰   " + "0.01 💰/sec"
	# 1: Comet
	var comet_cost = GameManager.BUILDINGS[1].base_cost * (1 + GameManager.BUILDINGS[1].level * GameManager.BUILDING_COST_MULTIPLIER)
	var comet_dps = GameManager.BUILDINGS[1].base_dps
	Comet_Button.text = format_number(comet_cost) + " 💰"
	Comet_Description.text = format_number(comet_dps) + " 💰   " + format_number(comet_dps/10) + " 💰/sec"
	# 2: Spaceship
	var ship_cost = GameManager.BUILDINGS[2].base_cost * (1 + GameManager.BUILDINGS[2].level * GameManager.BUILDING_COST_MULTIPLIER)
	var ship_dps = GameManager.BUILDINGS[2].base_dps
	Spaceship_Button.text = format_number(ship_cost) + " 💰"
	Spaceship_Description.text = format_number(ship_dps) + " 💰   " + format_number(ship_dps/10) + " 💰/sec"
	# 3: Space Station
	var station_cost = GameManager.BUILDINGS[3].base_cost * (1 + GameManager.BUILDINGS[3].level * GameManager.BUILDING_COST_MULTIPLIER)
	var station_dps = GameManager.BUILDINGS[3].base_dps
	SpaceStation_Button.text = format_number(station_cost) + " 💰"
	SpaceStation_Description.text = format_number(station_dps) + " 💰   " + format_number(station_dps/10) + " 💰/sec"
	# 4: Moon
	var moon_cost = GameManager.BUILDINGS[4].base_cost * (1 + GameManager.BUILDINGS[4].level * GameManager.BUILDING_COST_MULTIPLIER)
	var moon_dps = GameManager.BUILDINGS[4].base_dps
	Moon_Button.text = format_number(moon_cost) + " 💰"
	Moon_Description.text = format_number(moon_dps) + " 💰   " + format_number(moon_dps/10) + " 💰/sec"
	# 5: Alien
	var alien_cost = GameManager.BUILDINGS[5].base_cost * (1 + GameManager.BUILDINGS[5].level * GameManager.BUILDING_COST_MULTIPLIER)
	var alien_dps = GameManager.BUILDINGS[5].base_dps
	Alien_Button.text = format_number(alien_cost) + " 💰"
	Alien_Description.text = format_number(alien_dps) + " 💰   " + format_number(alien_dps/10) + " 💰/sec"
	# 6: Planet
	var planet_cost = GameManager.BUILDINGS[6].base_cost * (1 + GameManager.BUILDINGS[6].level * GameManager.BUILDING_COST_MULTIPLIER)
	var planet_dps = GameManager.BUILDINGS[6].base_dps
	Planet_Button.text = format_number(planet_cost) + " 💰"
	Planet_Description.text = format_number(planet_dps) + " 💰   " + format_number(planet_dps/10) + " 💰/sec"
	# 7: Star
	var star_cost = GameManager.BUILDINGS[7].base_cost * (1 + GameManager.BUILDINGS[7].level * GameManager.BUILDING_COST_MULTIPLIER)
	var star_dps = GameManager.BUILDINGS[7].base_dps
	Star_Button.text = format_number(star_cost) + " 💰"
	Star_Description.text = format_number(star_dps) + " 💰   " + format_number(star_dps/10) + " 💰/sec"
	# 8: Galaxy
	var galaxy_cost = GameManager.BUILDINGS[8].base_cost * (1 + GameManager.BUILDINGS[8].level * GameManager.BUILDING_COST_MULTIPLIER)
	var galaxy_dps = GameManager.BUILDINGS[8].base_dps
	Galaxy_Button.text = format_number(galaxy_cost) + " 💰"
	Galaxy_Description.text = format_number(galaxy_dps) + " 💰   " + format_number(galaxy_dps/10) + " 💰/sec"
	# 9: Universe
	var universe_cost = GameManager.BUILDINGS[9].base_cost * (1 + GameManager.BUILDINGS[9].level * GameManager.BUILDING_COST_MULTIPLIER)
	var universe_dps = GameManager.BUILDINGS[9].base_dps
	Universe_Button.text = format_number(universe_cost) + " 💰"
	Universe_Description.text = format_number(universe_dps) + " 💰   " + format_number(universe_dps/10) + " 💰/sec"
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
	var scene := load(COMMON_SCENE_PATH)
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
@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

@onready var GameManager = get_node("/root/GameManager")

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

# Satelite
@onready var Satelite_Button: Button = $UserInterface/Upgrades/Satelite/Upgrade/Button
@onready var Satelite_Description: Label = $UserInterface/Upgrades/Satelite/Description
# Comet
@onready var Comet_Button: Button = $UserInterface/Upgrades/Comet/Upgrade/Button
@onready var Comet_Description: Label = $UserInterface/Upgrades/Comet/Description
# Spaceship
@onready var Spaceship_Button: Button = $UserInterface/Upgrades/Spaceship/Upgrade/Button
@onready var Spaceship_Description: Label = $UserInterface/Upgrades/Spaceship/Description
# Space Station
@onready var SpaceStation_Button: Button = $"UserInterface/Upgrades/Space Station/Upgrade/Button"
@onready var SpaceStation_Description: Label = $"UserInterface/Upgrades/Space Station/Description"
# Moon
@onready var Moon_Button: Button = $UserInterface/Upgrades/Moon/Upgrade/Button
@onready var Moon_Description: Label = $UserInterface/Upgrades/Moon/Description
# Alien
@onready var Alien_Button: Button = $UserInterface/Upgrades/Alien/Upgrade/Button
@onready var Alien_Description: Label = $UserInterface/Upgrades/Alien/Description
# Planet
@onready var Planet_Button: Button = $UserInterface/Upgrades/Planet/Upgrade/Button
@onready var Planet_Description: Label = $UserInterface/Upgrades/Planet/Description
# Star
@onready var Star_Button: Button = $UserInterface/Upgrades/Star/Upgrade/Button
@onready var Star_Description: Label = $UserInterface/Upgrades/Star/Description
# Galaxy
@onready var Galaxy_Button: Button = $UserInterface/Upgrades/Galaxy/Upgrade/Button
@onready var Galaxy_Description: Label = $UserInterface/Upgrades/Galaxy/Description
# Universe
@onready var Universe_Button: Button = $UserInterface/Upgrades/Universe/Upgrade/Button
@onready var Universe_Description: Label = $UserInterface/Upgrades/Universe/Description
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
