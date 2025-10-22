extends Node

@export var coins: float

@export var coins_per_click: float
@export var coins_per_second: float

@export var last_running_time: int

@export var progress_data: String = "res://Resources/Progress/progress_data.tres"

func _add_coins(amount: float) -> void:
	coins = coins + amount
	pass

func _subtract_coins(amount: float) -> void:
	coins = coins - amount
	pass

func _apply_offline_income() -> void:
	var now = Time.get_unix_time_from_system()
	
	var delta = now - last_running_time
	if delta > 0:
		coins += delta * coins_per_second

func _save() -> void:
	var progress_res = load(progress_data) as ProgressData
	
	if progress_res:
		progress_res.coins = coins
		
		progress_res.coins_per_click = coins_per_click
		progress_res.coins_per_second = coins_per_second
		
		progress_res.last_running_time = last_running_time
		
		ResourceSaver.save(progress_res, progress_data)
	pass

func _load() -> void:
	var progress_res = load(progress_data) as Resource
	
	if progress_res:
		coins = progress_res.get("coins")
		
		coins_per_click = progress_res.get("coins_per_click")
		coins_per_second = progress_res.get("coins_per_second")
		
		last_running_time = progress_res.get("last_running_time")
	pass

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
