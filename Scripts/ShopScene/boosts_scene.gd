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

@onready var x2money_timeout: Button = $UserInterface/Upgrades/Click1/Button
@onready var x2money_permament: Button = $UserInterface/Upgrades/Click2/Button

func _ready() -> void:
	print("✅ BoostsShopScene initialized.")

	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)

	ClickButton.pressed.connect(_on_click_button_pressed)
	CommonButton.pressed.connect(_on_passive_button_pressed)
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	BoostsButton.disabled = true
	
	x2money_timeout.pressed.connect(GameManager.activate_money_x2)
	x2money_permament.pressed.connect(_permament_money_x2)
	
	_update_user_interface()

func _process(_delta: float) -> void:
	_update_user_interface()

func _permament_money_x2() -> void:
	if GameManager.diamonds >= 1000:
		GameManager.permament_money_x2 = 2
		GameManager.diamonds -= 1000
		GameManager._update_total_dps()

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
	
	if GameManager.permament_money_x2 == 2:
		x2money_timeout.disabled = true
		x2money_permament.disabled = true
	elif GameManager.is_money_x2_active == true:
		x2money_timeout.disabled = true
	else:
		x2money_timeout.disabled = false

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
			
