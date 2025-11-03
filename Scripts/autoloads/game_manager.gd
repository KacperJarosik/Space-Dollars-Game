extends Node

signal coins_changed(new_value: float)  # 🟢 nowy sygnał

@export var coins: float
@export var coins_per_click: float
@export var coins_per_second: float
@export var last_running_time: int
@export var progress_data: String = "res://Resources/Progress/progress_data.tres"
@onready var game_timer: Timer = $UserInterface/GameTimer

func _ready() -> void:
	_load()
	_apply_offline_income()
	# Ustaw dopiero po wczytaniu, żeby nie nadpisać z pliku
	coins_per_second = 0.01
	coins_per_click = 1

	if not game_timer:
		game_timer = Timer.new()
		add_child(game_timer)

	game_timer.wait_time = 1.0
	game_timer.autostart = true
	game_timer.one_shot = false
	game_timer.start()
	game_timer.timeout.connect(_on_game_timer_timeout)

func _on_game_timer_timeout() -> void:
	_add_coins(coins_per_second)
	
#func _process(delta: float) -> void:
	#_add_coins(coins_per_second)
	

func _add_coins(amount: float) -> void:
	coins += amount
	emit_signal("coins_changed", coins)  # 🟢 emitujemy sygnał
	#pass

func _subtract_coins(amount: float) -> void:
	coins -= amount
	emit_signal("coins_changed", coins)  # 🟢 emitujemy sygnał
	#pass

func _apply_offline_income() -> void:
	var now = Time.get_unix_time_from_system()
	var delta = now - last_running_time
	if delta > 0:
		coins += delta * coins_per_second
		emit_signal("coins_changed", coins)  # 🟢 emit po aktualizacji

func _save() -> void:
	var progress_res = load(progress_data) as ProgressData
	if progress_res:
		progress_res.coins = coins
		progress_res.coins_per_click = coins_per_click
		progress_res.coins_per_second = coins_per_second
		progress_res.last_running_time = last_running_time
		ResourceSaver.save(progress_res, progress_data)
	#pass

func _load() -> void:
	var progress_res = load(progress_data) as Resource
	if progress_res:
		coins = progress_res.get("coins")
		coins_per_click = progress_res.get("coins_per_click")
		coins_per_second = progress_res.get("coins_per_second")
		last_running_time = progress_res.get("last_running_time")
	#pass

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
