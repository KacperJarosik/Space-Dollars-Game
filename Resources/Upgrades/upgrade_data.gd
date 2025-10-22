extends Resource
class_name UpgradeData

@export var upgrade_name: String = ""
@export_multiline var description: String = ""

@export var cost: float = 0.0
@export var cost_multiplier: float = 0.0

@export var level: int = 0
@export var max_level: int = 0

@export var bonus_per_level_click: float = 0.0
@export var bonus_per_level_passive: float = 0.0

@export var icon: Texture2D
