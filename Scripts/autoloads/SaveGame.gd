class_name SaveGame
extends Resource

# Zmienne proste
@export var coins: float = 0.0
@export var diamonds: float = 0.0
@export var coins_per_click: float = 1.0
@export var click_level: int = 0
@export var last_running_time: int = 0
@export var moon_upgrade_cost: int = 100
@export var passive_income_cost: int = 1
@export var money_x2_cost: int = 1
@export var permament_money_x2: int = 1

# Tablice słowników (zapisujemy tylko to co się zmienia, czyli level/is_bought)
# Strukturę: { "NazwaBudynku": level, ... }
@export var buildings_levels: Dictionary = {}
@export var buildings_counts: Dictionary = {}
@export var upgrades_bought: Dictionary = {}
@export var premium_unique_bought: Dictionary = {}
