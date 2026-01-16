# common.tscn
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

@onready var CommonButtons: Array
@onready var CommonDescriptions: Array

func _ready() -> void:
	print("✅ CommonShopScene initialized.")
	
	CommonButtons = [
		Satelite_Button, Comet_Button, Spaceship_Button,
		SpaceStation_Button, Moon_Button, Alien_Button,
		Planet_Button, Star_Button, Galaxy_Button,
		Universe_Button
	]

	CommonDescriptions = [
		Satelite_Description, Comet_Description, Spaceship_Description,
		SpaceStation_Description, Moon_Description, Alien_Description, 
		Planet_Description, Star_Description, Galaxy_Description,
		Universe_Description
	]
	
	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)
	
	ClickButton.pressed.connect(_on_click_button_pressed)
	CommonButton.pressed.connect(_on_passive_button_pressed)
	CommonButton.disabled = true
	
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	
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
	
	_update_user_interface()

func _process(_delta: float) -> void:
	_update_user_interface()
	
func _upgrade(value: int) -> void:
	AudioManager.play_button_click()
	var cost = GameManager.BUILDINGS[value].base_cost * pow(GameManager.BUILDING_COST_MULTIPLIER, GameManager.BUILDINGS[value].count)
	if cost < GameManager.coins:
		GameManager.coins -= cost
		GameManager.BUILDINGS[value].count += 1
		#GameManager.coins_per_click += GameManager.BUILDINGS[value].base_dps
		GameManager._update_total_dps()
		_update_user_interface()

func _update_buildings_upgrades_buttons():
	for i in range(GameManager.BUILDINGS.size()):
		var b = GameManager.BUILDINGS[i]
		var cost = b.base_cost * pow(GameManager.BUILDING_COST_MULTIPLIER, b.count)
		var should_disable = GameManager.coins < cost
		CommonButtons[i].disabled = should_disable
		CommonButtons[i].focus_mode = Control.FOCUS_NONE if should_disable else Control.FOCUS_ALL
		if should_disable and CommonButtons[i].has_focus():
			CommonButtons[i].release_focus()

func _update_buildings_upgrades_ui():
	for i in range(GameManager.BUILDINGS.size()):
		var b = GameManager.BUILDINGS[i]
		var owned = GameManager.buildings_owned[i]
		
		var cost = b.base_cost * pow(GameManager.BUILDING_COST_MULTIPLIER, b.count)
		var total_dps = b.base_dps * owned

		CommonButtons[i].text = Utils.format_number(cost) + " $"
		CommonDescriptions[i].text = "N: " + str(b.count) + "  " + Utils.format_number(b.base_dps * 2 ** b.level) + " $/sec"

func _update_user_interface() -> void:
	if not GameManager:
		return
	
	# --- TopBar ---
	if CurrentCurrencyLabel:
		CurrentCurrencyLabel.text    = Utils.format_number(GameManager.coins) + " $"
		PerSecoundCurrencyLabel.text = Utils.format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"
	
	# --- BottomBar ---	
	if CurrentPremiumCurrencyLabel:
		CurrentPremiumCurrencyLabel.text = Utils.format_number(GameManager.diamonds)
	
	# --- Upgrades ---	
	_update_buildings_upgrades_ui()
	
	_update_buildings_upgrades_buttons()


func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene := load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

func _on_back_button_pressed() -> void:
	AudioManager.play_menu_close()
	var main_scene := load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)

func _on_passive_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopCommonScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

func _on_boosts_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopBoostScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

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
