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
		GameManager.coins = 0.0
		GameManager.coins_per_click = 1.0
		GameManager.coins_per_second = 0.0
		GameManager.last_running_time = Time.get_unix_time_from_system()
		GameManager.diamonds = 0
		GameManager._save()
		print("🆕 Nowa gra rozpoczęta — wartości zresetowane.")

	# 🔁 Przejście do sceny głównej
	var next_scene = load(MainScene)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
	else:
		push_error("❌ Nie udało się wczytać sceny: " + MainScene)


func _on_continue_button_pressed() -> void:
	if GameManager:
		GameManager._load()
		GameManager._apply_offline_income()
	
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
	get_tree().quit()
	pass
