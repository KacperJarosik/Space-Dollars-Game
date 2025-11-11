extends Node2D

# --- SCENY I REFERENCJE ---
@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"

@onready var GameManager = get_node("/root/GameManager")

# --- UI ---
#@onready var CurrentCurrencyLabel: Label = $UserInterface/TopBar/CurrentCurrencyLabel
#@onready var PerSecoundCurrencyLabel: Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

# --- MOON ---
@onready var moon: Node2D = $moon
@onready var MoonArea2D: Area2D = $moon/AnimatedSprite2D2/Area2D
@onready var ClickTimer: Timer = $UserInterface/ClickTimer

# --- LOGIKA ---
var can_click: bool = true


# --- READY ---
func _ready() -> void:
	# Połącz sygnały
	if GameManager:
		GameManager.coins_changed.connect(_on_coins_changed)

	# Obsługa kliknięć księżyca
	MoonArea2D.input_event.connect(_on_moon_input_event)

	# Timer cooldown
	ClickTimer.stop()
	ClickTimer.wait_time = 0.15
	ClickTimer.one_shot = true
	ClickTimer.timeout.connect(_on_click_cooldown_timeout)

	# Aktywuj kolizję
	$moon/AnimatedSprite2D2/Area2D/CollisionShape2D.disabled = false

	# Odśwież UI przy starcie
	_update_user_interface()


# --- PROCESS ---
func _process(delta: float) -> void:
	if GameManager:
		GameManager.add_coins(GameManager.coins_per_second * delta)
	pass


# --- UI ---
func _on_coins_changed(new_value: float) -> void:
	_update_user_interface()

func _update_user_interface() -> void:
	if not GameManager:
		return

	#CurrentCurrencyLabel.text = "Space Dollars: " + str(round(GameManager.coins))
	#PerSecoundCurrencyLabel.text = str(round(GameManager.coins_per_second)) + " / sec"


# --- MOON KLIKANIE ---
func _on_moon_input_event(_viewport, event, _shape_idx) -> void:
	if not can_click:
		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("Moon clicked!")
		GameManager.add_coins(GameManager.coins_per_click)

		can_click = false
		ClickTimer.start()


func _on_click_cooldown_timeout() -> void:
	can_click = true


# --- MENU ---
func _on_menu_button_pressed() -> void:
	var next_scene := load(MainMenu)
	get_tree().change_scene_to_packed(next_scene)
