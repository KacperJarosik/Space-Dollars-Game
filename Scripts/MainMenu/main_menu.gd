extends Node2D

@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"
@export var SettingsScene: String = "res://Scenes/SettingsScene/settings_scene.tscn"
@export var CreditsScene: String = "res://Scenes/ShopScene/credits.tscn"
@onready var GameManager = get_node("/root/GameManager")

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	AudioManager.play_button_click()
	if GameManager:
		# 🔄 Ustawienie domyślnych wartości — nowa gra
		reset_to_defaults()
		print("🆕 Nowa gra rozpoczęta — wartości zresetowane.")

	# 🔁 Przejście do sceny głównej
	var next_scene = load(MainScene)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
	else:
		push_error("❌ Nie udało się wczytać sceny: " + MainScene)


func _on_continue_button_pressed() -> void:
	#if GameManager:
		#GameManager._load()
		#GameManager._apply_offline_income()
	
	AudioManager.play_button_click()
	var next_scene = load(MainScene)
	get_tree().change_scene_to_packed(next_scene)
	pass


func _on_settings_button_pressed() -> void:
	AudioManager.play_button_click()
	var next_scene = load(SettingsScene)
	get_tree().change_scene_to_packed(next_scene)
	pass


func _on_credits_button_pressed() -> void:
	AudioManager.play_button_click()
	var next_scene = load(CreditsScene)
	get_tree().change_scene_to_packed(next_scene)
	pass


func _on_quit_button_pressed() -> void:
	AudioManager.play_button_click()
	GameManager.last_running_time = Time.get_unix_time_from_system()
	GameManager.save_game()
	get_tree().quit()
	pass

# ==================== RESET SYSTEM ====================

func reset_to_defaults() -> void:
	print("--- PERFORMING HARD RESET ---")
	GameManager.click_level = 0
	# 1. Reset listy budynków (zerowanie leveli)
	for b in GameManager.BUILDINGS:
		b.level = 0
		b.count = 0
		
	# 2. Reset listy ulepszeń (wszystkie na niekupione)
	for u in GameManager.CLICK_UPGRADES:
		u.is_bought = false
		
	for p in GameManager.PremiumShopUniqueContent:
		p.bought = false
		
	# 3. Reset głównych zmiennych (wartości wzięte z góry Twojego skryptu)
	GameManager.coins = 0.0
	GameManager.diamonds = 100
	GameManager.coins_per_click = 1.0
	# coins_per_second przeliczy się samo w _update_total_dps()
	
	# 5. Wyłączenie aktywnych bonusów (jeśli trwają)
	#GameManager.is_money_x2_active = false
	#if GameManager.money_x2_timer:
		#GameManager.money_x2_timer.stop()
		
	# 6. Aktualizacja logiki i UI
	GameManager._update_total_dps()
	GameManager.last_running_time = Time.get_unix_time_from_system()
	GameManager.save_game()
	
	print("Game reset logic completed. Save file overwritten.")
