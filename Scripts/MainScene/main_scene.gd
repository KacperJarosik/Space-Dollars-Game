extends Node2D

@onready var planet_clicked_sound: AudioStreamPlayer = $PlanetClickedSound

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var ShopClickScene: String = "res://Scenes/ShopScene/click_scene.tscn" # 🛒

@onready var GameManager = get_node("/root/GameManager")
 
@onready var MoonArea2D: Area2D = $UserInterface/Moon/AnimatedSprite2D2/Area2D
@onready var MoonSprite: AnimatedSprite2D = $UserInterface/Moon/AnimatedSprite2D2
@onready var CurrentCurrencyLabel = $UserInterface/CurrentCurrencyLabel
@onready var per_secound_currency_label: Label = $UserInterface/PerSecoundCurrencyLabel
@onready var click_timer: Timer = $UserInterface/ClickTimer
@onready var game_timer: Timer = $UserInterface/GameTimer
@onready var menu_button: Button = $UserInterface/BottomBox/MenuButton
@onready var shop_button: Button = $UserInterface/BottomBox/ShopButton # 🛒

var can_click: bool = true
var default_animation: String = "default"

func _ready() -> void:
	print("✅ MoonArea2D:", MoonArea2D)
	print("✅ ClickTimer:", click_timer)
	print("✅ MenuButton:", menu_button)
	print("✅ ShopButton:", shop_button) # 🛒
	
	# 🟢 sygnał z GameManagera
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)

	# 🟢 sygnały interakcji
	MoonArea2D.input_event.connect(_on_moon_input_event)
	click_timer.one_shot = true
	click_timer.wait_time = 0.15
	click_timer.timeout.connect(_on_click_cooldown_timeout)

	# 🟢 połączenie przycisków
	if menu_button:
		menu_button.pressed.connect(_on_menu_button_pressed)
	if shop_button: # 🛒
		shop_button.pressed.connect(_on_shop_button_pressed)

	_update_user_interface()

# --- Pasywny przyrost ---
func _process(delta: float) -> void:
	if GameManager:
		GameManager._add_coins(GameManager.coins_per_second * delta / 2)
		per_secound_currency_label.text = str(snapped(GameManager.coins_per_second, 0.1)) + " DPS"

# --- Kliknięcie księżyca ---
func _on_moon_input_event(_viewport, event, _shape_idx) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("🌕 Moon clicked!")

		# 🔊 Dźwięk kliknięcia planety – restart od początku
		if planet_clicked_sound:
			planet_clicked_sound.stop()
			planet_clicked_sound.play(0)
		
		moon_click_pop()
		
		if GameManager:
			GameManager._add_coins(GameManager.coins_per_click)
		
		can_click = false
		click_timer.start()

# --- Koniec cooldownu ---
func _on_click_cooldown_timeout() -> void:
	can_click = true
	if MoonSprite.animation != default_animation:
		MoonSprite.play(default_animation)

# --- Aktualizacja UI ---
func _on_coins_changed(new_value: float) -> void:
	_update_user_interface()

func _update_user_interface() -> void:
	if not GameManager:
		return
	CurrentCurrencyLabel.text = str(snapped(GameManager.coins, 0.1)) + " $"

# --- Obsługa przycisku menu ---
func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("📜 Przejście do menu głównego.")
	else:
		push_error("❌ Nie udało się wczytać sceny: " + MainMenu)

# --- Obsługa przycisku sklepu --- 🛒
func _on_shop_button_pressed() -> void:
	AudioManager.play_menu_open()
	var shop_scene = load(ShopClickScene)
	if shop_scene:
		get_tree().change_scene_to_packed(shop_scene)
		print("🛍️ Przejście do sklepu.")
	else:
		push_error("❌ Nie udało się wczytać sceny sklepu: " + ShopScene)
		
func moon_click_pop():
	var tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(MoonSprite, "scale", Vector2(1.15, 1.15), 0.05)
	tween.tween_property(MoonSprite, "scale", Vector2(1.0, 1.0), 0.07)
