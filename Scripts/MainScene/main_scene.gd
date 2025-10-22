extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"

@onready var GameManager = get_node("/root/GameManager")

@onready var CurrentCurrencyLabel = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var PerSecoundCurrencyLabel = $UserInterface/TopBar/PerSecoundCurrencyLabel

@onready var ClickableObject = $UserInterface/ClickArea/ClickableObject

func _ready() -> void:
	_update_user_interface()
	pass
	
func _process(delta: float) -> void:
	if GameManager:
		GameManager._add_coins(GameManager.coins_per_second * delta)
		_update_user_interface()
	pass

func _update_user_interface() -> void:
	if CurrentCurrencyLabel:
		CurrentCurrencyLabel.text = str(round(GameManager.coins))
	
	if PerSecoundCurrencyLabel:
		PerSecoundCurrencyLabel.text = str(round(GameManager.coins_per_second)) + " / sec"
	pass

func _on_menu_button_pressed() -> void:
	var next_scene = load(MainMenu)
	get_tree().change_scene_to_packed(next_scene)
	pass

func _on_clickable_object_pressed() -> void:
	if GameManager:
		GameManager._add_coins(GameManager.coins_per_click)
		_update_user_interface()
	pass
