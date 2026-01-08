extends Node2D

@export var MainMenu       : String = "res://Scenes/MainMenu/main_menu.tscn"
@export var ShopCommonScene: String = "res://Scenes/ShopScene/common.tscn" # 🛒
@export var ShopCredit     : String = "res://Scenes/ShopScene/credits.tscn" # 🛒


@onready var   AdArea2D : Area2D   = $UserInterface/Ad/Sprite2D/Area2D
@onready var   AdSprite : Sprite2D = $UserInterface/Ad/Sprite2D

@onready var MoonArea2D : Area2D           = $UserInterface/Moon/AnimatedSprite2D/Area2D
@onready var MoonSprite : AnimatedSprite2D = $UserInterface/Moon/AnimatedSprite2D

@onready var        CurrentCurrencyLabel : Label = $UserInterface/CurrentCurrencyLabel
@onready var CurrentPremiumCurrencyLabel : Label = $UserInterface/BottomBox/PremiumCurrencyBox/CurrentPremiumCurrencyLabel

@onready var PerSecoundCurrencyLabel : Label = $UserInterface/PerSecoundCurrencyLabel

@onready var click_timer : Timer = $UserInterface/ClickTimer
@onready var  game_timer : Timer = $UserInterface/GameTimer

@onready var MainMenuButton: Button = $UserInterface/BottomBox/MainMenuButton
@onready var     ShopButton: Button = $UserInterface/BottomBox/ShopButton

var can_click: bool = true
var default_animation: String = "default"

func _ready() -> void:
	# GameManagera
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)
		GameManager.diamonds_changed.connect(_on_diamonds_changed)

	# MoonArea2D
	MoonArea2D.input_event.connect(_on_moon_input_event)
	click_timer.one_shot = true
	click_timer.wait_time = 0.15
	click_timer.timeout.connect(_on_click_cooldown_timeout)
	
	# AdArea2D
	AdArea2D.input_event.connect(_on_ad_input_event)

	# MainMenuButton
	if MainMenuButton:
		MainMenuButton.pressed.connect(_on_menu_button_pressed)
	
	# ShopButton
	if ShopButton: 
		ShopButton.pressed.connect(_on_shop_button_pressed)

	_update_user_interface()

func _process(delta: float) -> void:
	_update_user_interface()

func _on_coins_changed(new_value: float) -> void:
	_update_user_interface()
	
func _on_diamonds_changed(new_value: float) -> void:
	print('diamonds_changed')
	_update_user_interface()

# moon click
func _on_moon_input_event(_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("moon clicked")

		AudioManager.play_planet_clicked()
		
		_emit_click_circle(event.position)

		if GameManager:
			GameManager._add_coins(GameManager.coins_per_click * (1 +0.01*GameManager.get_bought_click_upgrades_count()) * GameManager.permament_money_x2)
		
		can_click = false
		click_timer.start()

func _emit_click_circle(screen_pos: Vector2) -> void:
	var mat := MoonSprite.material as ShaderMaterial
	if mat == null:
		return
	var local = MoonSprite.to_local(screen_pos)
	var tex := MoonSprite.sprite_frames.get_frame_texture(
		MoonSprite.animation,
		MoonSprite.frame
	)
	
	if tex == null:
		return
		
	var size = tex.get_size()
	if MoonSprite.centered:
		local += size / 2.0
		
	local.x = clamp(local.x, 0, size.x)
	local.y = clamp(local.y, 0, size.y)
	
	var uv = local / size
	mat.set_shader_parameter("click_pos", uv)
	mat.set_shader_parameter("click_active", true)
	mat.set_shader_parameter("radius", 0.5)

	var t = create_tween()
	t.tween_property(mat, "shader_parameter/radius", 0.5, 0.25)
	t.tween_property(mat, "shader_parameter/radius", 0.0, 0.5)
	t.tween_callback(_hide_click_circle)

func _hide_click_circle():
	var mat := MoonSprite.material as ShaderMaterial
	if mat:
		mat.set_shader_parameter("click_active", false)

func _on_click_cooldown_timeout() -> void:
	can_click = true
	if MoonSprite.animation != default_animation:
		MoonSprite.play(default_animation)

# ad click
func _on_ad_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("ad clicked")
		
		#AudioManager.play_ad_clicked()
		
		AdManager.show_rewarded()

	pass

# menu button
func _on_menu_button_pressed() -> void:
	GameManager._save()
	
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("transition to main menu")
	else:
		push_error("failed to load shop scene: " + MainMenu)

# shop button
func _on_shop_button_pressed() -> void:
	AudioManager.play_menu_open()
	var shop_scene = load(ShopCommonScene)
	
	if shop_scene:
		get_tree().change_scene_to_packed(shop_scene)
		print("transition to shop")
	else:
		push_error("failed to load shop scene: " + ShopCommonScene)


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
# update ui
func _update_user_interface() -> void:
	if not GameManager:
		return
	
	CurrentCurrencyLabel.text    = format_number(snapped(GameManager.coins, 0.1)) + " $"
	PerSecoundCurrencyLabel.text = format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"

	CurrentPremiumCurrencyLabel.text = format_number(GameManager.diamonds)
	
	if not AdManager:
		return
	
	if not AdManager._is_initialized:
		return
	
	AdSprite.hide()
	
	if not AdManager.AdMobNode.is_rewarded_ad_loaded():
		return
		
	AdSprite.show()
	


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var shop_scene = load(ShopCredit)
			
			if shop_scene:
				get_tree().change_scene_to_packed(shop_scene)
				print("transition to shop")
			else:
				push_error("failed to load shop scene: " + ShopCommonScene)
