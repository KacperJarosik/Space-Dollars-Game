extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

@onready var GameManager = get_node("/root/GameManager")
@onready var menu_button: Button = $UserInterface/TopBar/MenuButton
@onready var back: Button = $UserInterface/BottomBar/Back
@onready var current_currency_label: Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var per_secound_currency_label: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

# 🟡 Ulepszenia
@onready var passive_money_upgrade: HBoxContainer = $"UserInterface/Passive Money Upgrade"
@onready var money_x_2: HBoxContainer = $"UserInterface/Money x2"
@onready var moon_upgrade: HBoxContainer = $"UserInterface/Moon Upgrade"

func _ready() -> void:
	print("✅ Shop scene initialized.")
	print("✅ MenuButton:", menu_button)
	print("✅ BackButton:", back)

	# 🟢 Połączenia przycisków
	if menu_button:
		menu_button.pressed.connect(_on_menu_button_pressed)
	if back:
		back.pressed.connect(_on_back_button_pressed)

	# 🟢 Połączenie z GameManagerem
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)

	# 🟢 Obsługa przycisków ulepszeń
	if passive_money_upgrade.has_node("Button"):
		passive_money_upgrade.get_node("Button").pressed.connect(_on_passive_money_upgrade_pressed)
	if money_x_2.has_node("Button"):
		money_x_2.get_node("Button").pressed.connect(_on_money_x2_pressed)
	if moon_upgrade.has_node("Button"):
		moon_upgrade.get_node("Button").pressed.connect(_on_moon_upgrade_pressed)

	_update_user_interface()

# --- Aktualizacja UI ---
func _process(delta: float) -> void:
	if GameManager:
		var effective_per_second = GameManager.coins_per_second
		if GameManager.is_money_x2_active:
			effective_per_second *= 2
		per_secound_currency_label.text = "💰/sec " + str(snapped(effective_per_second, 0.01))

func _on_coins_changed(_new_value: float) -> void:
	_update_user_interface()

func _update_user_interface() -> void:
	if not GameManager:
		return
	current_currency_label.text = "💰 " + str(snapped(GameManager.coins, 0.01))

# --- Obsługa przycisku menu ---
func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("📜 Powrót do menu głównego.")
	else:
		push_error("❌ Nie udało się wczytać sceny: " + MainMenu)

# --- Obsługa przycisku powrotu ---
func _on_back_button_pressed() -> void:
	AudioManager.play_menu_close()
	var main_scene = load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)
		print("⬅️ Powrót do głównej sceny.")
	else:
		push_error("❌ Nie udało się wczytać sceny: " + MainScene)

# --- 🟢 Ulepszenie: Passive Money Upgrade ---
func _on_passive_money_upgrade_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	GameManager.coins_per_second += 0.01
	print("💸 Passive income increased! Now:", GameManager.coins_per_second)
	_update_user_interface()

# --- 🟢 Ulepszenie: Money x2 (30s) ---
func _on_money_x2_pressed() -> void:
	AudioManager.play_button_click()
	if GameManager:
		GameManager.activate_money_x2(30.0)
	_update_user_interface()

# --- 🟢 Ulepszenie: Moon Upgrade ---
func _on_moon_upgrade_pressed() -> void:
	AudioManager.play_button_click()
	if not GameManager:
		return
	if GameManager.coins < 100:
		print("❌ Not enough coins for Moon Upgrade (cost: 100$)")
		return

	GameManager._subtract_coins(100)
	GameManager.coins_per_click += 1
	print("🌕 Moon upgrade purchased! +1$ per click. Cost: 100$")
	_update_user_interface()
