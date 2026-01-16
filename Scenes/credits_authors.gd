extends Node2D

@export var MainMenu       : String = "res://Scenes/MainMenu/main_menu.tscn"

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass


func _on_main_menu_button_pressed() -> void:
	GameManager.save_game()
	
	AudioManager.play_menu_open()
	var next_scene = load(MainMenu)
	
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)
		print("transition to main menu")
	else:
		push_error("failed to load shop scene: " + MainMenu)
