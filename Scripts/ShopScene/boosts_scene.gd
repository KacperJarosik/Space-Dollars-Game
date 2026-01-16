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

# --- Instant Money ---
@onready var InstantStarProfitButton : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel1/Click1/VBoxContainer2/MarginContainer/Button
@onready var CosmicMegaPayoutButton  : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel2/Click2/VBoxContainer2/MarginContainer/Button

@onready var NebulaTimeVaultButton   : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel3/Click3/VBoxContainer2/MarginContainer/Button
@onready var GalacticTimeHoardButton : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel4/Click4/VBoxContainer2/MarginContainer/Button

@onready var QuantumProsperityButton : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel5/Click1/VBoxContainer2/MarginContainer/Button
@onready var BlackHoleWealthButton   : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer/Panel6/Click2/VBoxContainer2/MarginContainer/Button

# --- Bonus Effects ---

@onready var StellarBoost      : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel1/Click1/VBoxContainer2/MarginContainer/Button
@onready var QuantumMoneySurge : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel2/Click2/VBoxContainer2/MarginContainer/Button
	
@onready var CometClicker         : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel3/Click3/VBoxContainer2/MarginContainer/Button
@onready var MeteorClickAmplifier : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel4/Click4/VBoxContainer2/MarginContainer/Button
	
@onready var StellarOverdrive     : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel5/Click1/VBoxContainer2/MarginContainer/Button
@onready var EternalStarAscension : Button = $UserInterface/Upgrades/ScrollContainer/VBoxContainer/VBoxContainer2/Panel6/Click1/VBoxContainer2/MarginContainer/Button

@onready var PremiumShopContentButtons: Array
@onready var PremiumShopUniqueContentButtons: Array

func _ready() -> void:
	print("✅ BoostsShopScene initialized.")
	
	PremiumShopContentButtons = [
		InstantStarProfitButton, CosmicMegaPayoutButton, NebulaTimeVaultButton,
		GalacticTimeHoardButton, QuantumProsperityButton, BlackHoleWealthButton
	]
	
	for i in range(PremiumShopContentButtons.size()):
		var button = PremiumShopContentButtons[i]
		
		button.pressed.connect(_buy_content.bind(i))
	
	
	PremiumShopUniqueContentButtons = [
		StellarBoost, QuantumMoneySurge, CometClicker, 
		MeteorClickAmplifier, StellarOverdrive, EternalStarAscension
	]
	
	for i in range(PremiumShopUniqueContentButtons.size()):
		var button = PremiumShopUniqueContentButtons[i]
		
		button.pressed.connect(_buy_unique_content.bind(i))

	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)

	ClickButton.pressed.connect(_on_click_button_pressed)
	CommonButton.pressed.connect(_on_passive_button_pressed)
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	BoostsButton.disabled = true
	
	_update_user_interface()

func _process(_delta: float) -> void:
	_update_user_interface()

func _buy_content(value: int) -> void:
	AudioManager.play_button_click()
	var cost = GameManager.PremiumShopContent[value].cost
	if cost <=  GameManager.diamonds:
		GameManager.diamonds -= cost
		
		var multiplier =  GameManager.PremiumShopContent[value].multiplier

		var income_per_type
		match GameManager.PremiumShopContent[value].type:
			"sec":
				income_per_type = 1 * GameManager.coins_per_second
			
			"min":
				income_per_type = 60 * GameManager.coins_per_second
			
			"h":
				income_per_type = 3600 * GameManager.coins_per_second
		
		var income = multiplier * income_per_type
		
		GameManager._add_coins(income)
		
		GameManager._premium_bonus_duration_timer_restart()

func _buy_unique_content(value: int) -> void:
	AudioManager.play_button_click()
	var cost = GameManager.PremiumShopUniqueContent[value].cost
	if cost <=  GameManager.diamonds:
		GameManager.diamonds -= cost
		
		GameManager.PremiumShopUniqueContent[value].bought = true
		
		GameManager._premium_bonus_duration_timer_restart()
		
		if GameManager.PremiumShopUniqueContent[value].name == "Stellar Overdrive":
			GameManager._double_dps_duration_timer_restart()

#func _permament_money_x2() -> void:
	#if GameManager.diamonds >= 1000:
		#GameManager.permament_money_x2 = 2
		#GameManager.diamonds -= 1000
		#GameManager._update_total_dps()

func _update_premium_content_buttons():
	for i in range(GameManager.PremiumShopContent.size()):
		var content = GameManager.PremiumShopContent[i]
		
		var button = PremiumShopContentButtons[i]
		
		
		var should_disable = GameManager.diamonds < content.cost
		button.disabled = should_disable
		button.focus_mode = Control.FOCUS_NONE if should_disable else Control.FOCUS_ALL
		
		if should_disable and button.has_focus():
			button.release_focus()
			
func _update_premium_unique_content_buttons():
	for i in range(GameManager.PremiumShopUniqueContent.size()):
		var content = GameManager.PremiumShopUniqueContent[i]
		
		var button = PremiumShopUniqueContentButtons[i]
		
		var hbox   = button.get_node("HBoxContainer")
		
		if GameManager.PremiumShopUniqueContent[i].bought:
			button.text = "Active"
			hbox.hide()
		else:
			button.text = " "
			hbox.show()
		
		var should_disable = GameManager.PremiumShopUniqueContent[i].bought or (GameManager.diamonds < content.cost)
		button.disabled = should_disable
		button.focus_mode = Control.FOCUS_NONE if should_disable else Control.FOCUS_ALL
		
		if should_disable and button.has_focus():
			button.release_focus()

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
		
	_update_premium_content_buttons()
	_update_premium_unique_content_buttons()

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
			
