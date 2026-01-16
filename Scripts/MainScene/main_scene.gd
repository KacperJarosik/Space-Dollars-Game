extends Node2D

@export var MainMenu       : String = "res://Scenes/MainMenu/main_menu.tscn"

# ---  ---
@export var ShopClickScene  : String = "res://Scenes/ShopScene/click.tscn" # 🛒
@export var ShopCommonScene : String = "res://Scenes/ShopScene/common.tscn" # 🛒
@export var ShopBoostScene  : String = "res://Scenes/ShopScene/boosts_scene.tscn" # 🛒

@export var ShopCredit: String = "res://Scenes/ShopScene/credits.tscn" # 🛒

# --- Ad ---
@onready var AdArea2D : Area2D   = $UserInterface/Ad/Padding/Sprite2D/Area2D
@onready var AdSprite : Sprite2D = $UserInterface/Ad/Padding/Sprite2D

# ---  ---
@onready var CurrentCurrencyLabel    : Label = $UserInterface/CurrentCurrencyLabel
@onready var PerSecoundCurrencyLabel : Label = $UserInterface/PerSecoundCurrencyLabel

# --- Moon ---
@onready var MoonArea2D : Area2D           = $UserInterface/Moon/Padding/AnimatedSprite2D/Area2D
@onready var MoonSprite : AnimatedSprite2D = $UserInterface/Moon/Padding/AnimatedSprite2D

@onready var MoonTimer  : Timer            = $UserInterface/MoonTimer

# --- BottomBar ---
@onready var MainMenuButton : Button = $UserInterface/BottomBox/MainMenuButton
@onready var ShopButton     : Button = $UserInterface/BottomBox/ShopButton

# --- Diamonds ---
@onready var DiamondSprite               : TextureRect = $UserInterface/BottomBox/PremiumCurrencyBox/TextureRect
@onready var CurrentPremiumCurrencyLabel : Label       = $UserInterface/BottomBox/PremiumCurrencyBox/CurrentPremiumCurrencyLabel

# --- LuckyShip ---
@onready var LuckyShipLabelsContainer   : VBoxContainer = $UserInterface/VBoxContainer/VBoxContainer1
@onready var LuckyShipDurationLabel     : Label         = $UserInterface/VBoxContainer/VBoxContainer1/LuckyShipDurationLabel

@onready var LuckyShip                  : Sprite2D      = $CreaturaCropped

# --- PremiumBonus ---
@onready var PremiumBonusLabelsContainer : VBoxContainer = $UserInterface/VBoxContainer/VBoxContainer2
@onready var PremiumBonusDurationLabel   : Label         = $UserInterface/VBoxContainer/VBoxContainer2/PremiumBonusDurationLabel

# --- DoubleDPS ---
@onready var DoubleDPSLabelsContainer : VBoxContainer = $UserInterface/VBoxContainer/VBoxContainer3
@onready var DoubleDPSDurationLabel   : Label         = $UserInterface/VBoxContainer/VBoxContainer3/PremiumBonusDurationLabel

@onready var BackgroundSprite : Sprite2D = $Background

@onready var Cloud1 : Sprite2D = $UserInterface/Chmura1
@onready var Cloud2 : Sprite2D = $UserInterface/Chmura2
@onready var Cloud3 : Sprite2D = $UserInterface/Chmura3

@onready var AlienCat : Sprite2D = $CreaturaCropped
@onready var MoneyBag : Sprite2D = $"Money-bag"

@export var FireworkScene: PackedScene
const MAX_FIREWORKS := 15
var firework_pool: Array[GPUParticles2D] = []
var firework_index := 0

var frenzy_enabled: bool = false

var can_click: bool = true
var default_animation: String = "default"

func _ready() -> void:
	# GameManagera
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)
		GameManager.diamonds_changed.connect(_on_diamonds_changed)
	
	RandomNumberGenerator.new().randomize()
	
	# AdArea2D
	AdArea2D.input_event.connect(_on_ad_input_event)
	
	# MoonArea2D
	MoonArea2D.input_event.connect(_on_moon_input_event)
	MoonTimer.one_shot = true
	MoonTimer.wait_time = 0.15
	MoonTimer.timeout.connect(_on_moon_cooldown_timeout)

	# MainMenuButton
	if MainMenuButton:
		MainMenuButton.pressed.connect(_on_menu_button_pressed)
	
	# ShopButton
	if ShopButton: 
		ShopButton.pressed.connect(_on_shop_button_pressed)
	

	enable_shaders_frenzy()
	start_pulse_tween(Cloud1)
	start_pulse_tween(Cloud2)
	start_pulse_tween(Cloud3)
	start_pulse_tween(AlienCat, 1.3,1.0)
	_update_user_interface()
	_init_firework_pool()

func _process(delta: float) -> void:
	_update_user_interface()

func _on_coins_changed(new_value: float) -> void:
	_update_user_interface()
	
func _on_diamonds_changed(new_value: float) -> void:
	_update_user_interface()

func _init_firework_pool():
	if not FireworkScene:
		return
	for i in range(MAX_FIREWORKS):
		var fw_node = FireworkScene.instantiate() as Node2D
		add_child(fw_node)
		var particles = fw_node.get_node("GPUParticles2D") as GPUParticles2D
		particles.emitting = false
		firework_pool.append(fw_node)

func _on_ad_input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("ad clicked")
		
		AdSprite.hide()
		
		AudioManager.play_ad_clicked()
		
		AdManager.show_rewarded()

func _on_lucky_ship_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			
			if not GameManager.LuckyShipClickTimer.is_stopped():
				GameManager.LuckyShipClickTimer.stop()
				
				GameManager._lucky_ship_duration_timer_restart()

func _on_moon_input_event(_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("moon clicked")
		AudioManager.play_planet_clicked()
		
		trigger_ripple(get_viewport().get_mouse_position())
		emit_fireworks(get_viewport().get_mouse_position(), frenzy_enabled)
		
		if GameManager:
			GameManager._add_coins(GameManager.coins_per_click * (1 +0.01*GameManager.get_bought_click_upgrades_count()) * GameManager.permament_money_x2)
		
		can_click = false
		MoonTimer.start()

func trigger_ripple(screen_pos: Vector2) -> void:
	var mat := MoonSprite.material as ShaderMaterial
	if mat == null:
		return

	var tex := MoonSprite.sprite_frames.get_frame_texture(
		MoonSprite.animation,
		MoonSprite.frame
	)
	
	if tex == null:
		return
		
	var local_pos = MoonSprite.to_local(screen_pos)

	var size := tex.get_size()
	if MoonSprite.centered:
		local_pos += size * 0.5

	local_pos.x = clamp(local_pos.x, 0.0, size.x)
	local_pos.y = clamp(local_pos.y, 0.0, size.y)

	var uv : Vector2 = local_pos / size

	mat.set_shader_parameter("ripple_center", uv)
	mat.set_shader_parameter("ripple_time", Time.get_ticks_msec() / 1000.0)
	
func emit_fireworks(screen_pos: Vector2, run: bool = true) -> void:
	if not run:
		return
	if not FireworkScene:
		return
	var fw = FireworkScene.instantiate() as Node2D
	fw.global_position = screen_pos
	var effects_node = get_node("UserInterface/Effects")
	effects_node.add_child(fw)
	fw.z_index = 0
	var particles = fw.get_node("GPUParticles2D")
	particles.emitting = true

	particles.finished.connect(func():
		fw.queue_free()
	)

func _hide_click_circle():
	var mat := MoonSprite.material as ShaderMaterial
	if mat:
		mat.set_shader_parameter("click_active", false)

func _on_moon_cooldown_timeout() -> void:
	can_click = true
	if not frenzy_enabled:
		if MoonSprite.animation != default_animation:
			MoonSprite.play(default_animation)

func _on_menu_button_pressed() -> void:
	GameManager.save_game()
	
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("transition to main menu")
	else:
		push_error("failed to load shop scene: " + MainMenu)

func _on_shop_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene = load(ShopCommonScene)
	
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("transition to shop")
	else:
		push_error("failed to load shop scene: " + ShopCommonScene)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var next_scene = load(ShopCredit)
			
			if next_scene:
				get_tree().change_scene_to_packed(next_scene)
				print("transition to shop")
			else:
				push_error("failed to load shop scene: " + ShopCredit)

func _update_user_interface() -> void:
	if not GameManager:
		return
	
	# --- TopBar ---
	if CurrentCurrencyLabel:
		CurrentCurrencyLabel.text    = Utils.format_number(snapped(GameManager.coins, 0.1)) + " $"
		PerSecoundCurrencyLabel.text = Utils.format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"
	
	# --- BottomBar ---	
	if CurrentPremiumCurrencyLabel:
		CurrentPremiumCurrencyLabel.text = Utils.format_number(GameManager.diamonds)
	
	# --- Ad ---
	AdSprite.hide()

	if AdManager.AdMobNode.is_rewarded_ad_loaded() and AdManager.AdTimer.is_stopped():
		AdSprite.show()
	
	disable_shaders_frenzy()
	
	# --- LuckyShip ---
	
	LuckyShip.hide()
	
	if not GameManager.LuckyShipClickTimer.is_stopped():
		LuckyShip.show()
	
	LuckyShipLabelsContainer.hide()
	
	if not GameManager.LuckyShipDurationTimer.is_stopped():
		LuckyShipLabelsContainer.show()
		
		LuckyShipDurationLabel.text = Utils.format_secounds(GameManager.LuckyShipDurationTimer.time_left)
		
		enable_shaders_frenzy()
		
	# --- PremiumBonus ---
	PremiumBonusLabelsContainer.hide()
	
	if not GameManager.PremiumBonusDurationTimer.is_stopped():
		PremiumBonusLabelsContainer.show()
		
		PremiumBonusDurationLabel.text = Utils.format_secounds(GameManager.PremiumBonusDurationTimer.time_left)
		
		enable_shaders_frenzy()
		
	# --- DoubleDPS ---
	
	DoubleDPSLabelsContainer.hide()
	
	if not GameManager.DoubleDPSDurationTimer.is_stopped():
		DoubleDPSLabelsContainer.show()
		
		DoubleDPSDurationLabel.text = Utils.format_secounds(GameManager.DoubleDPSDurationTimer.time_left)
		
		enable_shaders_frenzy()
	

	
func enable_shaders_frenzy():
	frenzy_enabled = true
	var new_bg = load("res://Assets/frenzy_bg.png") as Texture2D
	BackgroundSprite.texture = new_bg
	MoonSprite.animation = "frenzy"
	MoonSprite.play()
	MoneyBag.material.set_shader_parameter("enabled",true)
	Cloud1.material.set_shader_parameter("enabled", true)
	Cloud2.material.set_shader_parameter("enabled", true)
	Cloud3.material.set_shader_parameter("enabled", true)
	CurrentCurrencyLabel.material.set_shader_parameter("enabled", true)
	PerSecoundCurrencyLabel.material.set_shader_parameter("enabled", true)

func disable_shaders_frenzy():
	frenzy_enabled = false
	var old_bg = load("res://Assets/background.png") as Texture2D
	BackgroundSprite.texture = old_bg
	MoonSprite.animation = "default"
	MoonSprite.play()
	MoneyBag.material.set_shader_parameter("enabled",false)
	Cloud1.material.set_shader_parameter("enabled", false)
	Cloud2.material.set_shader_parameter("enabled", false)
	Cloud3.material.set_shader_parameter("enabled", false)
	CurrentCurrencyLabel.material.set_shader_parameter("enabled", false)
	PerSecoundCurrencyLabel.material.set_shader_parameter("enabled", false)

func start_pulse_tween(sprite: Node2D, scale_factor: float = 1.05, duration: float = 1.5):
	var tween = create_tween()
	var original_scale = sprite.scale
	duration = duration + randf() * 0.4
	tween.set_loops()
	tween.tween_property(sprite, "scale", original_scale * scale_factor, duration) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(sprite, "scale", original_scale, duration) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_IN_OUT)
