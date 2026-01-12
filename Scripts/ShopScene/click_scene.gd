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

@onready var ClickButtons      : Array
@onready var ClickDescriptions : Array

var MaxState : String = 'MAX'

func _ready() -> void:
	print("✅ ClickShopScene initialized.")
	
	ClickButtons = [
		OrbitalFinger_Button, LunarTap_Button, FingerOfSpace_Button, CosmicLuckFinger_Button,
		StellarRichesFinger_Button, TouchOfPlanetaryFortune_Button, TouchOfAlienTechnology_Button,
		GalacticGoldPress_Button, TouchOfUniversalFortune_Button, FingerOfTimeAndSpace_Button
	]
	ClickDescriptions = [
		OrbitalFinger_Description, LunarTap_Description, FingerOfSpace_Description, CosmicLuckFinger_Description,
		StellarRichesFinger_Description, TouchOfPlanetaryFortune_Description, TouchOfAlienTechnology_Description,
		GalacticGoldPress_Description, TouchOfUniversalFortune_Description, FingerOfTimeAndSpace_Description
	]

	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)

	ClickButton.pressed.connect(_on_click_button_pressed)
	ClickButton.disabled = true
	
	CommonButton.pressed.connect(_on_passive_button_pressed)
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	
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
	
	_update_user_interface()

func _process(_delta: float) -> void:
	_update_user_interface()

func _upgrade(value: int) -> void:
	var cost = GameManager.CLICK_UPGRADES[value].base_cost
	if cost < GameManager.coins and GameManager.CLICK_UPGRADES[value].is_bought == false:
		GameManager.coins -= cost
		GameManager.CLICK_UPGRADES[value].is_bought = true
		
	_update_user_interface()

func _update_click_upgrades_ui():
	for i in range(GameManager.CLICK_UPGRADES.size()):
		var upgrade = GameManager.CLICK_UPGRADES[i]
		
		var description = ClickDescriptions[i]
		
		if upgrade.is_bought:
			description.add_theme_color_override("font_color", Color.DARK_GRAY)
		else:
			description.remove_theme_color_override("font_color")
			
		description.text =  "+1% of DPS to click"

func _update_click_upgrades_buttons():
	for i in range(GameManager.CLICK_UPGRADES.size()):
		var upgrade = GameManager.CLICK_UPGRADES[i]
		
		var button = ClickButtons[i]
		
		var should_disable = GameManager.coins < upgrade.base_cost
		button.disabled = should_disable
		button.focus_mode = Control.FOCUS_NONE if should_disable else Control.FOCUS_ALL
		if should_disable and button.has_focus():
			button.release_focus()
			
		if upgrade.is_bought:
			button.text     = MaxState
			button.disabled = true
			button.focus_mode = Control.FOCUS_NONE
			if button.has_focus():
				button.release_focus()
		else:
			button.text = Utils.format_number(upgrade.base_cost) + " $"
			button.disabled = (upgrade.base_cost > GameManager.coins)
		
		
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
	_update_click_upgrades_ui()
	
	_update_click_upgrades_buttons()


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
