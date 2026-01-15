extends Node

# --- 🎵 Preload dźwięków ---
@onready var menu_shop_open_sound : AudioStream = preload("res://Assets/sfx/window_open.ogg")
@onready var menu_shop_close_sound: AudioStream = preload("res://Assets/sfx/window_close.ogg")
@onready var button_click : AudioStream = preload("res://Assets/sfx/button_click.ogg")

@onready var popup: AudioStream = preload("res://Assets/sfx/popup.ogg")

@onready var planet_clicked : AudioStream = preload("res://Assets/sfx/planet_click.ogg")
@onready var     ad_clicked : AudioStream = preload("res://Assets/sfx/button_click.ogg")

# --- 🔊 Odtwarzacze ---
@onready var ui_player:    AudioStreamPlayer = AudioStreamPlayer.new()
@onready var sfx_player:   AudioStreamPlayer = AudioStreamPlayer.new()
@onready var music_player: AudioStreamPlayer = AudioStreamPlayer.new()

func _ready() -> void:
	add_child(ui_player)
	add_child(sfx_player)
	add_child(music_player)

	# 🟢 Poprawione przypisanie busów (upewnia się, że bus istnieje)
	ui_player.bus = "UI" if AudioServer.get_bus_index("UI") != -1 else "Master"
	sfx_player.bus = "SFX" if AudioServer.get_bus_index("SFX") != -1 else "Master"
	music_player.bus = "Music" if AudioServer.get_bus_index("Music") != -1 else "Master"

	print("🎧 AudioManager gotowy!")

# =========================================================
# --- 🎚️ Główne funkcje odtwarzania ---
# =========================================================
func play_ui_sound(stream: AudioStream) -> void:
	if not stream:
		return
	ui_player.stop()
	ui_player.stream = stream
	ui_player.play()

func play_sfx(stream: AudioStream) -> void:
	if not stream:
		return
	sfx_player.stop()
	sfx_player.stream = stream
	sfx_player.play()

# =========================================================
# --- 🧩 Specyficzne funkcje dźwięków ---
# =========================================================
func play_menu_open() -> void:
	play_ui_sound(menu_shop_open_sound)

func play_menu_close() -> void:
	play_ui_sound(menu_shop_close_sound)

func play_button_click() -> void:
	play_ui_sound(button_click)

func play_popup() -> void:
	play_ui_sound(popup)

# =========================================================
# --- 🧩 Specyficzne funkcje dźwięków ---
# =========================================================

func play_planet_clicked() -> void:
	play_sfx(planet_clicked)
	
func play_ad_clicked() -> void:
	play_sfx(ad_clicked)

# =========================================================
# --- 🎵 Muzyka tła (opcjonalna) ---
# =========================================================
func play_music(stream: AudioStream, loop: bool = true, volume_db: float = 0.0) -> void:
	if not stream:
		return
	music_player.stop()
	music_player.stream = stream
	music_player.volume_db = volume_db
	music_player.stream_paused = false
	music_player.play()
	music_player.loop = loop

func stop_music() -> void:
	music_player.stop()
