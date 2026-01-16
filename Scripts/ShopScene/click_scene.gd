extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"

# ---  ---
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

# ---  ---
@export var ShopClickScene  : String = "res://Scenes/ShopScene/click.tscn" 
@export var ShopCommonScene : String = "res://Scenes/ShopScene/common.tscn" 
@export var ShopBoostScene  : String = "res://Scenes/ShopScene/boosts_scene.tscn" 

@export var ShopCredit      : String = "res://Scenes/ShopScene/credits.tscn" 

# --- TopBar ---
@onready var CurrentCurrencyLabel    : Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var PerSecoundCurrencyLabel : Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

# ---  ---
@onready var ClickButton  : Button = $"UserInterface/Click Upgrade/Button"
@onready var CommonButton : Button = $"UserInterface/Passive Upgrade/Button"
@onready var BoostsButton : Button = $"UserInterface/Boosts/Button"

# --- BottomBar ---
@onready var MainMenuButton : Button = $UserInterface/BottomBox/MainMenuButton
@onready var BackButton     : Button = $UserInterface/BottomBox/BackButton

# --- Diamonds ---
@onready var DiamondSprite               : TextureRect = $UserInterface/BottomBox/PremiumCurrencyBox/TextureRect
@onready var CurrentPremiumCurrencyLabel : Label = $UserInterface/BottomBox/PremiumCurrencyBox/CurrentPremiumCurrencyLabel

# --- Upgrades Names ---
@onready var finger_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/Panel/VBoxContainer/Click1/VBoxContainer/Finger_label
@onready var satellite_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel1/Click1/VBoxContainer/Satellite_label
@onready var comet_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel2/Click2/VBoxContainer/Comet_label
@onready var ship_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel3/Click3/VBoxContainer/Ship_label
@onready var station_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel4/Click4/VBoxContainer/Station_label
@onready var moon_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel5/Click1/VBoxContainer/Moon_label
@onready var alien_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel6/Click2/VBoxContainer/Alien_label
@onready var planet_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel7/Click2/VBoxContainer/Planet_label
@onready var star_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel8/Click2/VBoxContainer/Star_label
@onready var galaxy_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel9/Click2/VBoxContainer/Galaxy_label
@onready var universe_label: Label = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel10/Click2/VBoxContainer/Universe_label

# --- Upgrades Buttons ---
@onready var finger_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/Panel/VBoxContainer/Click1/VBoxContainer2/MarginContainer/Finger_button
@onready var satellite_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel1/Click1/VBoxContainer2/MarginContainer/Satellite_button
@onready var comet_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel2/Click2/VBoxContainer2/MarginContainer/Comet_button
@onready var ship_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel3/Click3/VBoxContainer2/MarginContainer/Ship_button
@onready var station_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel4/Click4/VBoxContainer2/MarginContainer/Station_button
@onready var moon_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel5/Click1/VBoxContainer2/MarginContainer/Moon_button
@onready var alien_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel6/Click2/VBoxContainer2/MarginContainer/Alien_button
@onready var planet_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel7/Click2/VBoxContainer2/MarginContainer/Planet_button
@onready var star_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel8/Click2/VBoxContainer2/MarginContainer/Star_button
@onready var galaxy_button: Button = $UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel9/Click2/VBoxContainer2/MarginContainer/Galaxy_button
@onready var universe__button: Button = $"UserInterface/Upgrades2/ScrollContainer/VBoxContainer/VBoxContainer/Panel10/Click2/VBoxContainer2/MarginContainer/Universe_ button"


## Orbital Finger
#@onready var OrbitalFinger_Button: Button = $"UserInterface/Upgrades/Orbital Finger/Upgrade/Button"
#@onready var OrbitalFinger_Description: Label = $"UserInterface/Upgrades/Orbital Finger/Description"
## Lunar Tap
#@onready var LunarTap_Button: Button = $"UserInterface/Upgrades/Lunar Tap/Upgrade/Button"
#@onready var LunarTap_Description: Label = $"UserInterface/Upgrades/Lunar Tap/Description"
## Finger of Space
#@onready var FingerOfSpace_Button: Button = $"UserInterface/Upgrades/Finger of Space/Upgrade/Button"
#@onready var FingerOfSpace_Description: Label = $"UserInterface/Upgrades/Finger of Space/Description"
## Cosmic Luck Finger
#@onready var CosmicLuckFinger_Button: Button = $"UserInterface/Upgrades/Cosmic Luck Finger/Upgrade/Button"
#@onready var CosmicLuckFinger_Description: Label = $"UserInterface/Upgrades/Cosmic Luck Finger/Description"
## Stellar Riches Finger
#@onready var StellarRichesFinger_Button: Button = $"UserInterface/Upgrades/Stellar Riches Finger/Upgrade/Button"
#@onready var StellarRichesFinger_Description: Label = $"UserInterface/Upgrades/Stellar Riches Finger/Description"
## Touch of Planetary Fortune
#@onready var TouchOfPlanetaryFortune_Button: Button = $"UserInterface/Upgrades/Touch of Planetary Fortune/Upgrade/Button"
#@onready var TouchOfPlanetaryFortune_Description: Label = $"UserInterface/Upgrades/Touch of Planetary Fortune/Description"
## Touch of Alien Technology
#@onready var TouchOfAlienTechnology_Button: Button = $"UserInterface/Upgrades/Touch of Alien Technology/Upgrade/Button"
#@onready var TouchOfAlienTechnology_Description: Label = $"UserInterface/Upgrades/Touch of Alien Technology/Description"
## Galactic Gold Press
#@onready var GalacticGoldPress_Button: Button = $"UserInterface/Upgrades/Galactic Gold Press/Upgrade/Button"
#@onready var GalacticGoldPress_Description: Label = $"UserInterface/Upgrades/Galactic Gold Press/Description"
## Touch of Universal Fortune
#@onready var TouchOfUniversalFortune_Button: Button = $"UserInterface/Upgrades/Touch of Universal Fortune/Upgrade/Button"
#@onready var TouchOfUniversalFortune_Description: Label = $"UserInterface/Upgrades/Touch of Universal Fortune/Description"
## Finger of Time and Space
#@onready var FingerOfTimeAndSpace_Button: Button = $"UserInterface/Upgrades/Finger of Time ond Space/Upgrade/Button"
#@onready var FingerOfTimeAndSpace_Description: Label = $"UserInterface/Upgrades/Finger of Time ond Space/Description"

@onready var BuildingsUpgradesButtons: Array
@onready var BuildingsUpgradesLabels: Array

var MaxState : String = 'MAX'

func _ready() -> void:
	print("✅ ClickShopScene initialized.")
	BuildingsUpgradesButtons = [satellite_button, comet_button, ship_button, station_button, moon_button, 
								alien_button, planet_button, star_button, galaxy_button, universe__button]
	BuildingsUpgradesLabels = [satellite_label, comet_label, ship_label, station_label, moon_label, 
								alien_label, planet_label, star_label, galaxy_label, universe_label]
	#ClickButtons = [
		#OrbitalFinger_Button, LunarTap_Button, FingerOfSpace_Button, CosmicLuckFinger_Button,
		#StellarRichesFinger_Button, TouchOfPlanetaryFortune_Button, TouchOfAlienTechnology_Button,
		#GalacticGoldPress_Button, TouchOfUniversalFortune_Button, FingerOfTimeAndSpace_Button
	#]
	#ClickDescriptions = [
		#OrbitalFinger_Description, LunarTap_Description, FingerOfSpace_Description, CosmicLuckFinger_Description,
		#StellarRichesFinger_Description, TouchOfPlanetaryFortune_Description, TouchOfAlienTechnology_Description,
		#GalacticGoldPress_Description, TouchOfUniversalFortune_Description, FingerOfTimeAndSpace_Description
	#]

	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)

	ClickButton.pressed.connect(_on_click_button_pressed)
	ClickButton.disabled = true
	
	CommonButton.pressed.connect(_on_passive_button_pressed)
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	
	#OrbitalFinger_Button.pressed.connect(_upgrade.bind(0))
	#LunarTap_Button.pressed.connect(_upgrade.bind(1))
	#FingerOfSpace_Button.pressed.connect(_upgrade.bind(2))
	#CosmicLuckFinger_Button.pressed.connect(_upgrade.bind(3))
	#StellarRichesFinger_Button.pressed.connect(_upgrade.bind(4))
	#TouchOfPlanetaryFortune_Button.pressed.connect(_upgrade.bind(5))
	#TouchOfAlienTechnology_Button.pressed.connect(_upgrade.bind(6))
	#GalacticGoldPress_Button.pressed.connect(_upgrade.bind(7))
	#TouchOfUniversalFortune_Button.pressed.connect(_upgrade.bind(8))
	#FingerOfTimeAndSpace_Button.pressed.connect(_upgrade.bind(9))
	finger_button.pressed.connect(_click_upgrade)
	satellite_button.pressed.connect(_upgrade_building.bind(0))
	comet_button.pressed.connect(_upgrade_building.bind(1)) 
	ship_button.pressed.connect(_upgrade_building.bind(2)) 
	station_button.pressed.connect(_upgrade_building.bind(3)) 
	moon_button.pressed.connect(_upgrade_building.bind(4)) 
	alien_button.pressed.connect(_upgrade_building.bind(5)) 
	planet_button.pressed.connect(_upgrade_building.bind(6)) 
	star_button.pressed.connect(_upgrade_building.bind(7)) 
	galaxy_button.pressed.connect(_upgrade_building.bind(8)) 
	universe__button.pressed.connect(_upgrade_building.bind(9))
	GameManager._update_total_dps()
	_update_user_interface()

func _process(_delta: float) -> void:
	_update_user_interface()

func _click_upgrade() -> void:
	AudioManager.play_button_click()
	var cost = GameManager.CLICK_UPGRADES[GameManager.click_level].base_cost
	if cost <= GameManager.coins and GameManager.click_level < 10:
		GameManager.coins -= cost
		GameManager.click_level += 1
	GameManager._update_total_dps()
	_update_user_interface()


func _upgrade_building(value: int) -> void:
	AudioManager.play_button_click()
	var cost = GameManager.BUILDINGS[value].base_cost * GameManager.BUILDING_UPGRADES_MULTIPLIER[GameManager.BUILDINGS[value].level]
	if cost <= GameManager.coins and GameManager.BUILDINGS[value].level < 3:
		GameManager.coins -= cost
		GameManager.BUILDINGS[value].level += 1
	_update_user_interface()

#func _update_click_upgrades_ui():
	#for i in range(GameManager.CLICK_UPGRADES.size()):
		#var upgrade = GameManager.CLICK_UPGRADES[i]
		#
		#var description = ClickDescriptions[i]
		#
		#if upgrade.is_bought:
			#description.add_theme_color_override("font_color", Color.DARK_GRAY)
		#else:
			#description.remove_theme_color_override("font_color")
			#
		#description.text =  "+1% of DPS to click"

func _update_upgrades_buttons():
	# Click Upgrades
	if GameManager.click_level == 10:
		finger_label.text = GameManager.CLICK_UPGRADES[9].name
		finger_button.text = MaxState
		finger_button.disabled = true
	else:
		finger_label.text = GameManager.CLICK_UPGRADES[GameManager.click_level].name
		finger_button.text = Utils.format_number(GameManager.CLICK_UPGRADES[GameManager.click_level].base_cost) + " $"
		finger_button.disabled = GameManager.coins < GameManager.CLICK_UPGRADES[GameManager.click_level].base_cost
	finger_button.focus_mode = Control.FOCUS_NONE if finger_button.disabled else Control.FOCUS_ALL
	if finger_button.disabled and finger_button.has_focus():
		finger_button.release_focus()
	# Buildings upgrades
	for i in range(10):
		var button = BuildingsUpgradesButtons[i]
		var labal = BuildingsUpgradesLabels[i]
		if GameManager.BUILDINGS[i].level >= 3:
			labal.text = GameManager.BUILDINGS[i].upgrade_name_3
			button.text = MaxState
			button.disabled = true
		else:
			match GameManager.BUILDINGS[i].level:
				0:
					labal.text = GameManager.BUILDINGS[i].upgrade_name_1
				1:
					labal.text = GameManager.BUILDINGS[i].upgrade_name_2
				_:
					labal.text = GameManager.BUILDINGS[i].upgrade_name_3
			button.text = Utils.format_number(GameManager.BUILDINGS[i].base_cost * GameManager.BUILDING_UPGRADES_MULTIPLIER[GameManager.BUILDINGS[i].level]) + " $"
			button.disabled = GameManager.coins < (GameManager.BUILDINGS[i].base_cost * GameManager.BUILDING_UPGRADES_MULTIPLIER[GameManager.BUILDINGS[i].level])
		button.focus_mode = Control.FOCUS_NONE if button.disabled else Control.FOCUS_ALL
		if button.disabled and button.has_focus():
			button.release_focus()
			pass
		
func _update_user_interface() -> void:
	if not GameManager:
		return
	
	# --- TopBar ---
	if CurrentCurrencyLabel:
		CurrentCurrencyLabel.text = Utils.format_number(GameManager.coins) + " $"
		PerSecoundCurrencyLabel.text = Utils.format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"
	
	# --- BottomBar ---	
	if CurrentPremiumCurrencyLabel:
		CurrentPremiumCurrencyLabel.text = Utils.format_number(GameManager.diamonds)
	
	# --- Upgrades ---	
	#_update_click_upgrades_ui()
	#
	_update_upgrades_buttons()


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
	var scene := load(ShopCommonScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

# --- Boosts ---
func _on_boosts_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopBoostScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

# --- Click Upgrade ---
func _on_click_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopClickScene)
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
