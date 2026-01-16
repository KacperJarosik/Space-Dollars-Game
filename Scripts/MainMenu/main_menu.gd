extends Node2D

@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"
@export var SettingsScene: String = "res://Scenes/SettingsScene/settings_scene.tscn"
@export var CreditsScene: String = "res://Scenes/credits_authors.tscn"
@onready var GameManager = get_node("/root/GameManager")

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	print("New Game")
	AudioManager.play_button_click()
	
	reset_to_defaults()

	var next_scene = load(MainScene)
	get_tree().change_scene_to_packed(next_scene)
	pass


func _on_continue_button_pressed() -> void:	
	print("Continue")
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


func reset_to_defaults() -> void:
	print("Reset Game")
	
	# --- ResetValues ---
	GameManager.coins = 0.0
	GameManager.diamonds = 0
	
	GameManager.coins_per_click   = 1.0
	
	GameManager.last_running_time = Time.get_unix_time_from_system()
	
	GameManager.click_level = 0
	
	# --- BUILDINGS ---
	for b in GameManager.BUILDINGS:
		b.level = 0
		b.count = 0
	
	# --- CLICK_UPGRADES ---
	for u in GameManager.CLICK_UPGRADES:
		u.is_bought = false
	
	# --- ResetPremiumShopUniqueContent ---
	for p in GameManager.PremiumShopUniqueContent:
		p.bought = false
		
	# --- Reload ---
	GameManager._update_total_dps()
	
	# --- SaveGame ---
	GameManager.save_game()
