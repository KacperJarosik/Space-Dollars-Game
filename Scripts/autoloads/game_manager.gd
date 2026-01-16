extends Node

signal coins_changed(new_value: float)
signal diamonds_changed(new_value: float)

const SPACE_DOLARS_OST___MAIN_THEME = preload("res://Assets/Space Dolars OST - Main Theme.ogg")

#@export var progress_data: String = "res://Resources/Progress/progress_data.tres"
@export  var progress_data: String = "user://Progress/progress_data.tres"

@onready var GameTimer

@onready var LuckyShipCheckTimer
@onready var LuckyShipClickTimer
@onready var LuckyShipDurationTimer

@onready var PremiumBonusDurationTimer

@onready var DoubleDPSDurationTimer

const SAVE_FILE_PATH: String = "user://savegame.tres"
# ======================================= SAVE VALUES =======================================
# --- Passive income buildings ---
var BUILDINGS := [
	{name = "Satellite",	base_cost = 15,			base_dps = 0.10,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Basic Satellite", upgrade_name_2 = "Lvl 2 Advanced Satellite", 	upgrade_name_3 = "Lvl 3 Quantum Satellite"},
	{name = "Comet",		base_cost = 100,		base_dps = 1.0,			level = 0, count = 0, upgrade_name_1 = "Lvl 1 Dusty Comet", 	upgrade_name_2 = "Lvl 2 Ice-Core Comet", 		upgrade_name_3 = "Lvl 3 Hyper Comet"},
	{name = "Spaceship",	base_cost = 1100,		base_dps = 8.0,			level = 0, count = 0, upgrade_name_1 = "Lvl 1 Explorer Ship", 	upgrade_name_2 = "Lvl 2 Warp Ship", 			upgrade_name_3 = "Lvl 3 Star-Cruiser"},
	{name = "Space Station",base_cost = 12000,		base_dps = 47.0,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Orbital Station", upgrade_name_2 = "Lvl 2 Research Station",		upgrade_name_3 = "Lvl 3 Galactic Station"},
	{name = "Moon",			base_cost = 130000,		base_dps = 260.0,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Small Moon", 		upgrade_name_2 = "Lvl 2 Terra-Moon", 			upgrade_name_3 = "Lvl 3 Mega-Moon"},
	{name = "Alien",		base_cost = 1400000,	base_dps = 1400.0,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Curious Alien", 	upgrade_name_2 = "Lvl 2 Advanced Alien", 		upgrade_name_3 = "Lvl 3 Overmind Alien"},
	{name = "Planet",		base_cost = 20000000,	base_dps = 7800.0,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Rocky Planet", 	upgrade_name_2 = "Lvl 2 Lush Planet", 			upgrade_name_3 = "Lvl 3 Stellar Planet"},
	{name = "Star",			base_cost = 330000000,	base_dps = 44000.0,		level = 0, count = 0, upgrade_name_1 = "Lvl 1 Red Dwarf", 		upgrade_name_2 = "Lvl 2 Yellow Star", 			upgrade_name_3 = "Lvl 3 Blue Giant"},
	{name = "Galaxy",		base_cost = 5100000000,	base_dps = 260000.0,	level = 0, count = 0, upgrade_name_1 = "Lvl 1 Spiral Galaxy", 	upgrade_name_2 = "Lvl 2 Giant Galaxy", 			upgrade_name_3 = "Lvl 3 Supercluster"},
	{name = "Universe",		base_cost = 75000000000,base_dps = 16000000.0,	level = 0, count = 0, upgrade_name_1 = "Lvl 1 Pocket Universe", upgrade_name_2 = "Lvl 2 Prime Universe", 		upgrade_name_3 = "Lvl 3 Multiverse Core"}
]

# --- Click upgrades ---
var CLICK_UPGRADES := [
	{name = "Lvl 1 Orbital Finger",      			base_cost = 50000,       	},
	{name = "Lvl 2 Lunar Tap",          			base_cost = 500000,      	},
	{name = "Lvl 3 Finger of Space",      			base_cost = 5000000,     	},
	{name = "Lvl 4 Cosmic Luck Finger",  			base_cost = 50000000,    	},
	{name = "Lvl 5 Stellar Riches Finger",			base_cost = 500000000,   	},
	{name = "Lvl 6 Touch of Planetary Fortune",		base_cost = 5000000000,  	},
	{name = "Lvl 7 Touch of Alien Technology",		base_cost = 50000000000, 	},
	{name = "Lvl 8 Galactic Gold Press",			base_cost = 500000000000,   },
	{name = "Lvl 9 Touch of Universal Fortune",		base_cost = 5000000000000,  },
	{name = "Lvl 10 Finger of Time ond Space",		base_cost = 50000000000000, },
]

var CreditShopContent := [
	{id = "quantum_spark", name = "Quantum Spark", price = 6.09,   diamonds = 100},
	{id = "photon_surge",  name = "Photon Surge",  price = 24.99,  diamonds = 500},
	{id = "graviton_flux", name = "Graviton Flux", price = 85.99,  diamonds = 2000} ,
	{id = "singularity",   name = "Singularity",   price = 309.99, diamonds = 10000},
]

var PremiumShopContent := [
	{name = "Instant Star Profit", cost = 10,   multiplier = 100,  type = 'sec'},
	{name = "Cosmic Mega Payout",  cost = 100,  multiplier = 1000, type = 'sec'},
	
	{name = "Nebula Time Vault",   cost = 120,  multiplier = 20,   type = 'min'},
	{name = "Galactic Time Hoard", cost = 310,  multiplier = 60,   type = 'min'},
	
	{name = "Quantum Prosperity",  cost = 1500, multiplier = 5,    type = 'h'},
	{name = "Black Hole Wealth",   cost = 2900, multiplier = 10,   type = 'h'},
]

var PremiumShopUniqueContent := [
	# 1.1x dps
	{name = "Stellar Boost",          cost = 10,   bought = false},
	{name = "Quantum Money Surge",    cost = 1500, bought = false},
	# click += 2% dps  
	{name = "Comet Clicker",          cost = 50,   bought = false},
	{name = "Meteor Click Amplifier", cost = 2000, bought = false},
	# 2x dps
	{name = "Stellar Overdrive",      cost = 100,  bought = false},
	{name = "Eternal Star Ascension", cost = 5000, bought = false},
]

# stan gry
@export var click_level: int = 0
@export var coins: float = 0.0
@export var diamonds: float = 1

@export var coins_per_click: float = 1.0
@export var coins_per_second: float = 0
@export var last_running_time: int = 0

const BUILDING_COST_MULTIPLIER := 1.07
const BUILDING_UPGRADES_MULTIPLIER := [25, 100, 500]

var buildings_owned: Array[int] = []

## --- Efekt Money x2 ---
#var is_money_x2_active: bool = false
#var money_x2_timer: Timer

var music_player: AudioStreamPlayer

# --- Koszty ulepszeń ---
var passive_income_cost: int = 1
var money_x2_cost: int = 1
var moon_upgrade_cost: int = 100
var permament_money_x2: int = 1

func _ready() -> void:
#	_load()
#	_apply_offline_income()

	# --- LuckyShip ---
	LuckyShipCheckTimer = Timer.new()
	add_child(LuckyShipCheckTimer)
	
	LuckyShipCheckTimer.one_shot = true
	LuckyShipCheckTimer.timeout.connect(_lucky_ship_click_timer_restart)
	
	LuckyShipClickTimer = Timer.new()
	add_child(LuckyShipClickTimer)
	
	LuckyShipClickTimer.one_shot = true
	LuckyShipClickTimer.timeout.connect(_lucky_ship_check_timer_restart)
	
	LuckyShipDurationTimer = Timer.new()
	add_child(LuckyShipDurationTimer)
	
	LuckyShipDurationTimer.one_shot = true
	LuckyShipDurationTimer.timeout.connect(_lucky_ship_check_timer_restart)
	
	LuckyShipDurationTimer.timeout.connect(_update_total_dps)

	
	_lucky_ship_check_timer_restart()
	
	# --- PremiumBonus ---
	PremiumBonusDurationTimer = Timer.new()
	add_child(PremiumBonusDurationTimer)
	
	PremiumBonusDurationTimer.one_shot = true
	
	PremiumBonusDurationTimer.timeout.connect(_update_total_dps)
		
	# --- DoubleDPS ---
	DoubleDPSDurationTimer = Timer.new()
	add_child(DoubleDPSDurationTimer)
	
	DoubleDPSDurationTimer.one_shot = true
	
	DoubleDPSDurationTimer.timeout.connect(_double_dps_duration_timer_timeout)
	
	DoubleDPSDurationTimer.timeout.connect(_update_total_dps)
	
	_double_dps_duration_timer_timeout()
	
	# --- Muzyka ---
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	music_player.stream = SPACE_DOLARS_OST___MAIN_THEME
	music_player.volume_db = -6
	music_player.autoplay = false
	music_player.play()
	music_player.connect("finished", Callable(self, "_on_music_finished"))

	# --- Timer pasywny ---
	GameTimer = Timer.new()
	add_child(GameTimer)
	
	GameTimer.wait_time = 1.0
	GameTimer.autostart = true
	GameTimer.one_shot = false
	GameTimer.connect("timeout", Callable(self, "_on_game_timer_timeout"))
	GameTimer.start()

	# --- Timer Money x2 ---
	#money_x2_timer = Timer.new()
	#money_x2_timer.one_shot = true
	#add_child(money_x2_timer)
	#money_x2_timer.connect("timeout", Callable(self, "_on_money_x2_timeout"))
	
	load_game()
	
	buildings_owned.resize(BUILDINGS.size())
	for i in range(buildings_owned.size()):
		buildings_owned[i] = 0
	
	_apply_offline_income()
	_update_total_dps()

func _lucky_ship_check_timer_restart() -> void:
	print("LuckyShipCheckTimer")
	LuckyShipCheckTimer.wait_time = randf_range(900, 1200)
	LuckyShipCheckTimer.start()

func _lucky_ship_click_timer_restart() -> void:
	print("LuckyShipClickTimer")
	LuckyShipClickTimer.wait_time = 15
	LuckyShipClickTimer.start()

func _lucky_ship_duration_timer_restart() -> void:
	print("LuckyShipDurationTimer")
	LuckyShipDurationTimer.wait_time = 60
	LuckyShipDurationTimer.start()
	_update_total_dps()

func _premium_bonus_duration_timer_restart() -> void:
	print("PremiumBonusDurationTimer")
	PremiumBonusDurationTimer.wait_time = randf_range(30, 300)
	PremiumBonusDurationTimer.start()
	_update_total_dps()
	
func _double_dps_duration_timer_restart() -> void:
	print("DoubleDPSDurationTimer")
	DoubleDPSDurationTimer.wait_time = 600
	DoubleDPSDurationTimer.start()
	pass
	
func _double_dps_duration_timer_timeout() -> void:
	PremiumShopUniqueContent[4].bought = false
	pass

func save_game() -> void:
	var save_data = SaveGame.new()
	
	# Zapisz proste zmienne
	save_data.coins = coins
	save_data.diamonds = diamonds
	save_data.coins_per_click = coins_per_click
	save_data.click_level = click_level
	save_data.last_running_time = Time.get_unix_time_from_system() # Zapisz czas wyjścia
	save_data.moon_upgrade_cost = moon_upgrade_cost
	save_data.passive_income_cost = passive_income_cost
	save_data.money_x2_cost = money_x2_cost
	save_data.permament_money_x2 = permament_money_x2
	
	# Zapisz poziomy budynków (mapowanie: Nazwa -> Poziom)
	for b in BUILDINGS:
		save_data.buildings_levels[b.name] = b.level
		save_data.buildings_counts[b.name] = b.count
	# Zapisz stan ulepszeń (mapowanie: Nazwa -> CzyKupione)
	for u in CLICK_UPGRADES:
		save_data.upgrades_bought[u.name] = u.is_bought
	
	for p in PremiumShopUniqueContent:
		save_data.premium_unique_bought[p.name] = p.bought
	
	# Zapisz na dysk
	var result = ResourceSaver.save(save_data, SAVE_FILE_PATH)
	if result == OK:
		print("Game saved successfully.")
	else:
		print("Error saving game: ", result)

func load_game() -> void:
	if not FileAccess.file_exists(SAVE_FILE_PATH):
		print("No save file found. Using defaults.")
		last_running_time = Time.get_unix_time_from_system() # Pierwsze uruchomienie
		return # Zostajemy przy wartościach domyślnych z góry skryptu
	
	var save_data = ResourceLoader.load(SAVE_FILE_PATH)
	if save_data is SaveGame: # Upewnij się, że to poprawny typ
		print("Save file found. Loading...")
		
		# Wczytaj proste zmienne
		coins = save_data.coins
		diamonds = save_data.diamonds
		coins_per_click = save_data.coins_per_click
		click_level = save_data.click_level
		last_running_time = save_data.last_running_time
		moon_upgrade_cost = save_data.moon_upgrade_cost
		passive_income_cost = save_data.passive_income_cost
		money_x2_cost = save_data.money_x2_cost
		permament_money_x2 = save_data.permament_money_x2
		
		# Wczytaj poziomy budynków (Inteligentne mapowanie)
		# Iterujemy po aktualnej liście budynków w grze
		for i in range(BUILDINGS.size()):
			var b_name = BUILDINGS[i].name
			if save_data.buildings_levels.has(b_name):
				BUILDINGS[i].level = save_data.buildings_levels[b_name]
			else:
				BUILDINGS[i].level = 0 # Nowy budynek, którego nie było w zapisie
			if save_data.buildings_counts.has(b_name):
				BUILDINGS[i].count = save_data.buildings_counts[b_name]
			else: 
				BUILDINGS[i].count = 0
		# Wczytaj ulepszenia
		for i in range(CLICK_UPGRADES.size()):
			var u_name = CLICK_UPGRADES[i].name
			if save_data.upgrades_bought.has(u_name):
				CLICK_UPGRADES[i].is_bought = save_data.upgrades_bought[u_name]
			else:
				CLICK_UPGRADES[i].is_bought = false
				
		for i in range(PremiumShopUniqueContent.size()):
			var p_name = PremiumShopUniqueContent[i].name
			if save_data.premium_unique_bought.has(p_name):
				PremiumShopUniqueContent[i].bought = save_data.premium_unique_bought[p_name]
			else:
				PremiumShopUniqueContent[i].bought = false

func get_bought_click_upgrades_count() -> int:
	var count: int = 0
	for upgrade in CLICK_UPGRADES:
		if upgrade.is_bought == true:
			count += 1
	return count

func get_building_cost(index: int) -> float:
	var base = BUILDINGS[index].base_cost
	var owned = buildings_owned[index]
	return ceil(base * pow(BUILDING_COST_MULTIPLIER, BUILDINGS[index].level))

func buy_building(index: int) -> void:
	var cost = get_building_cost(index)
	
	if coins < cost:
		print("Not enough coins.")
		return
	
	_subtract_coins(cost)
	buildings_owned[index] += 1
	_update_total_dps()
	
	print("Bought: ", BUILDINGS[index].name, " | Total owned: ", buildings_owned[index])

func _update_total_dps() -> void:
	var coins_per_second_total = 0
	
	for b in BUILDINGS:
		coins_per_second_total += b.base_dps * b.count * pow(2, b.level)
	
	for i in range(PremiumShopUniqueContent.size()):
		if PremiumShopUniqueContent[i].name == "Stellar Boost" and PremiumShopUniqueContent[i].bought == true:
			coins_per_second_total *= 1.1
			
		if PremiumShopUniqueContent[i].name == "Quantum Money Surge" and PremiumShopUniqueContent[i].bought == true:
			coins_per_second_total *= 1.1
			
		if PremiumShopUniqueContent[i].name == "Stellar Overdrive" and PremiumShopUniqueContent[i].bought == true:
			coins_per_second_total *= 2
		
		if PremiumShopUniqueContent[i].name == "Eternal Star Ascension" and PremiumShopUniqueContent[i].bought == true:
			coins_per_second_total *= 2
	
	if not LuckyShipDurationTimer.is_stopped():
		coins_per_second_total *= 7
		
	if not PremiumBonusDurationTimer.is_stopped():
		coins_per_second_total *= 1.5
	
	coins_per_second = coins_per_second_total
	
	var coins_per_click_total =  1 + coins_per_second * 0.01 * (1 + click_level)
	
	for i in range(PremiumShopUniqueContent.size()):
		if PremiumShopUniqueContent[i].name == "Comet Clicker" and PremiumShopUniqueContent[i].bought == true:
			coins_per_click_total += coins_per_second * 0.2
			
		if PremiumShopUniqueContent[i].name == "Meteor Click Amplifier" and PremiumShopUniqueContent[i].bought == true:
			coins_per_click_total += coins_per_second * 0.2
	
	coins_per_click = coins_per_click_total
	emit_signal("coins_changed", coins)  # UI refresh hack


# --- Muzyka w pętli ---
func _on_music_finished() -> void:
	music_player.play()


# --- Timer gry ---
func _on_game_timer_timeout() -> void:
	_add_coins(coins_per_second)


# --- Dodawanie/odejmowanie monet ---
func _add_coins(amount: float) -> void:
	coins += amount
	emit_signal("coins_changed", coins)

func _subtract_coins(amount: float) -> void:
	coins -= amount
	emit_signal("coins_changed", coins)

# --- Dodawanie/odejmowanie diamentów ---
func _add_diamonds(amount: float) -> void:
	diamonds += amount
	emit_signal("diamonds_changed", diamonds)

func _subtract_diamonds(amount: float) -> void:
	diamonds -= amount
	emit_signal("diamonds_changed", diamonds)


# --- Upgrade Moon Click ---
func upgrade_moon_click() -> void:
	if coins < moon_upgrade_cost:
		print("No enough coins")
		return
	_subtract_coins(moon_upgrade_cost)
	coins_per_click += 1
	moon_upgrade_cost += 100


# --- Upgrade Passive Income ---
func upgrade_passive_income() -> void:
	if diamonds < passive_income_cost:
		print("No enough diamonds")
		return
	_subtract_diamonds(passive_income_cost)
	coins_per_second += 0.01
	passive_income_cost += 1

# --- Money x2 ---
#func activate_money_x2(duration: float = 600.0) -> void:
	#if is_money_x2_active:
		#print("⚠️ Money x2 already active.")
		#return
	#if diamonds < money_x2_cost:
		#print("No enough diamonds")
		#return
	#is_money_x2_active = true
	#money_x2_timer.start(duration)
	#_subtract_diamonds(money_x2_cost)
	#print("🚀 Money x2 activated for " + str(duration) + "s")
	#_update_total_dps()

#func _on_money_x2_timeout() -> void:
	#is_money_x2_active = false
	#print("🕒 Money x2 expired.")
	#_update_total_dps()

# --- Dochód offline ---
func _apply_offline_income() -> void:
	var now = Time.get_unix_time_from_system()
	var delta = now - last_running_time
	if delta > 0:
		if delta > 4*60*60: # MAX 4h
			delta = 4*60*60
		coins += delta * coins_per_second
		emit_signal("coins_changed", coins)

# --- Zapis gry ---
#func _save() -> void:
	#var progress_res = load(progress_data) as Resource
	#if progress_res:
		#progress_res.set("coins", coins)
		#progress_res.set("diamonds", diamonds)
		#progress_res.set("coins_per_click", coins_per_click)
		#progress_res.set("coins_per_second", coins_per_second)
		#progress_res.set("last_running_time", last_running_time)
		 #zapis kosztów ulepszeń
		#progress_res.set("money_x2_cost", money_x2_cost)
		#progress_res.set("moon_upgrade_cost", moon_upgrade_cost)
		#progress_res.set("buildings_owned", buildings_owned)
		#ResourceSaver.save(progress_res, progress_data)


# --- Wczytywanie gry ---
#func _load() -> void:
	#var progress_res = load(progress_data) as Resource
	#if progress_res:
		#var c = progress_res.get("coins")
		#coins = c if c != null else 0.0
#
		#var d = progress_res.get("diamonds")
		#diamonds = d if d != null else 0.0
#
		#var cpc = progress_res.get("coins_per_click")
		#coins_per_click = cpc if cpc != null else 1.0
#
		#var pic = progress_res.get("coins_per_second")
		#coins_per_second = pic if pic != null else 0.1
#
		#var lrt = progress_res.get("last_running_time")
		#last_running_time = lrt if lrt != null else 0

#		var mx2c = progress_res.get("money_x2_cost")
#		money_x2_cost = mx2c if mx2c != null else 1

#		var muc = progress_res.get("moon_upgrade_cost")
#		moon_upgrade_cost = muc if muc != null else 100
		
#		var bo = progress_res.get("buildings_owned")
#		if bo != null and bo.size() == BUILDINGS.size():
#			buildings_owned = bo
#		else:
#			buildings_owned.resize(BUILDINGS.size())
#			for i in range(buildings_owned.size()):
#				buildings_owned[i] = 0
#
#		_update_total_dps()


# --- Reakcje na fokus ---
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		last_running_time = Time.get_unix_time_from_system()
		save_game()
	#match what:			
		#MainLoop.NOTIFICATION_APPLICATION_FOCUS_OUT:
			#last_running_time = Time.get_unix_time_from_system()
			#_save()
			#pass
		#MainLoop.NOTIFICATION_APPLICATION_FOCUS_IN:
			##_load()
			##_apply_offline_income()
			#pass

func _exit_tree() -> void:
	last_running_time = Time.get_unix_time_from_system()
	save_game()
	pass
