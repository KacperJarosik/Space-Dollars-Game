extends Node

signal coins_changed(new_value: float)

const SPACE_DOLARS_OST___MAIN_THEME = preload("res://Assets/Space Dolars OST - Main Theme.ogg")

@export var coins: float = 0.0
@export var coins_per_click: float = 1.0
@export var coins_per_second: float = 0.01
@export var last_running_time: int
@export var progress_data: String = "res://Resources/Progress/progress_data.tres"

@onready var game_timer: Timer = $UserInterface/GameTimer if has_node("UserInterface/GameTimer") else null

# --- Efekt Money x2 ---
var is_money_x2_active: bool = false
var money_x2_timer: Timer
var music_player: AudioStreamPlayer

func _ready() -> void:
	_load()
	_apply_offline_income()

	# --- Uruchom muzykę w tle ---
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	music_player.stream = SPACE_DOLARS_OST___MAIN_THEME
	music_player.volume_db = -6  # lekko przyciszona, możesz dostosować
	music_player.autoplay = false
	music_player.play()
	music_player.finished.connect(_on_music_finished)  # zapętlenie muzyki

	# --- Timer pasywnego przyrostu ---
	if not game_timer:
		game_timer = Timer.new()
		add_child(game_timer)
	game_timer.wait_time = 1.0
	game_timer.autostart = true
	game_timer.one_shot = false
	game_timer.timeout.connect(_on_game_timer_timeout)
	game_timer.start()

	# --- Timer efektu Money x2 ---
	money_x2_timer = Timer.new()
	money_x2_timer.one_shot = true
	add_child(money_x2_timer)
	money_x2_timer.timeout.connect(_on_money_x2_timeout)


# --- Zapętlenie muzyki ---
func _on_music_finished() -> void:
	music_player.play()


# --- Timer gry ---
func _on_game_timer_timeout() -> void:
	_add_coins(coins_per_second)


# --- Dodawanie monet ---
func _add_coins(amount: float) -> void:
	if is_money_x2_active:
		amount *= 2
	coins += amount
	emit_signal("coins_changed", coins)


# --- Odejmowanie monet ---
func _subtract_coins(amount: float) -> void:
	coins -= amount
	emit_signal("coins_changed", coins)


# --- Efekt Money x2 ---
func activate_money_x2(duration: float = 30.0) -> void:
	if is_money_x2_active:
		print("⚠️ Money x2 already active.")
		return
	is_money_x2_active = true
	money_x2_timer.start(duration)
	print("🚀 Money x2 activated for " + str(duration) + "s")


func _on_money_x2_timeout() -> void:
	is_money_x2_active = false
	print("🕒 Money x2 expired.")


# --- Dochód offline ---
func _apply_offline_income() -> void:
	var now = Time.get_unix_time_from_system()
	var delta = now - last_running_time
	if delta > 0:
		coins += delta * coins_per_second
		emit_signal("coins_changed", coins)


# --- Zapis gry ---
func _save() -> void:
	var progress_res = load(progress_data) as ProgressData
	if progress_res:
		progress_res.coins = coins
		progress_res.coins_per_click = coins_per_click
		progress_res.coins_per_second = coins_per_second
		progress_res.last_running_time = last_running_time
		ResourceSaver.save(progress_res, progress_data)


# --- Wczytywanie gry ---
func _load() -> void:
	var progress_res = load(progress_data) as Resource
	if progress_res:
		coins = progress_res.get("coins")
		coins_per_click = progress_res.get("coins_per_click")
		coins_per_second = progress_res.get("coins_per_second")
		last_running_time = progress_res.get("last_running_time")


# --- Reakcje na utratę / odzyskanie fokusu ---
func _notification(what: int) -> void:
	match what:
		MainLoop.NOTIFICATION_APPLICATION_FOCUS_OUT:
			last_running_time = Time.get_unix_time_from_system()
			_save()
		Node.NOTIFICATION_APPLICATION_FOCUS_IN:
			_load()
			_apply_offline_income()


func _exit_tree() -> void:
	last_running_time = Time.get_unix_time_from_system()
	_save()
