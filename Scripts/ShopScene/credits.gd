extends Node2D

@export var MainMenu: String = "res://Scenes/MainMenu/main_menu.tscn"

# ---  ---
@export var MainScene: String = "res://Scenes/MainScene/main_scene.tscn"

# ---  ---
@export var ShopClickScene  : String = "res://Scenes/ShopScene/click.tscn" 
@export var ShopCommonScene : String = "res://Scenes/ShopScene/common.tscn" 
@export var ShopBoostScene  : String = "res://Scenes/ShopScene/boosts_scene.tscn" 

@export var ShopCredit      : String = "res://Scenes/ShopScene/credits.tscn" 

# --- TopBar ---
@onready var CurrentCurrencyLabel    : Label = $UserInterface/TopBar/CurrentCurrencyLabel
@onready var PerSecoundCurrencyLabel : Label = $UserInterface/TopBar/PerSecoundCurrencyLabel

# ---  ---
@onready var ClickButton  : Button = $"UserInterface/Click Upgrade/Button"
@onready var CommonButton : Button = $"UserInterface/Passive Upgrade/Button"
@onready var BoostsButton : Button = $"UserInterface/Boosts/Button"

# --- BottomBar ---
@onready var MainMenuButton : Button = $UserInterface/BottomBox/MainMenuButton
@onready var BackButton     : Button = $UserInterface/BottomBox/BackButton

# --- Diamonds ---
@onready var DiamondSprite               : TextureRect = $UserInterface/BottomBox/PremiumCurrencyBox/TextureRect
@onready var CurrentPremiumCurrencyLabel : Label = $UserInterface/BottomBox/PremiumCurrencyBox/CurrentPremiumCurrencyLabel

# 💎 Google Play Billing
var billing_client: BillingClient
var products := {}  # Przechowuje informacje o produktach

# Product IDs (muszą się zgadzać z tymi w Google Play Console)
const PRODUCT_IDS := {
	"2137quantum_spark": {"diamonds": 100, "name": "Quantum Spark"},
	"2137photon_surge": {"diamonds": 500, "name": "Photon Surge"},
	"2137graviton_flux": {"diamonds": 2000, "name": "Graviton Flux"},
	"2137singularity": {"diamonds": 10000, "name": "Singularity"}
}

func _ready() -> void:
	print("✅ CreditsShopScene initialized.")
	
	MainMenuButton.pressed.connect(_on_menu_button_pressed)
	BackButton.pressed.connect(_on_back_button_pressed)
	
	ClickButton.pressed.connect(_on_click_button_pressed)
	CommonButton.pressed.connect(_on_passive_button_pressed)
	BoostsButton.pressed.connect(_on_boosts_button_pressed)
	
	_init_billing()
	
	_update_user_interface()

func _process(delta: float) -> void:
	_update_user_interface()

func _update_user_interface() -> void:
	if not GameManager:
		return
	
	# --- TopBar ---
	if CurrentCurrencyLabel:
		CurrentCurrencyLabel.text = Utils.format_number(GameManager.coins) + " $"
		PerSecoundCurrencyLabel.text = Utils.format_number(snapped(GameManager.coins_per_second, 0.1)) + " DPS"

	# --- BottomBar ---	
	if CurrentPremiumCurrencyLabel:
		CurrentPremiumCurrencyLabel.text = Utils.format_number(GameManager.diamonds)

# === BILLING INITIALIZATION ===
func _init_billing() -> void:
	billing_client = BillingClient.new()
	billing_client.connected.connect(_on_billing_connected)
	billing_client.disconnected.connect(_on_billing_disconnected)
	billing_client.connect_error.connect(_on_billing_connect_error)
	billing_client.query_product_details_response.connect(_on_product_details_response)
	billing_client.on_purchase_updated.connect(_on_purchase_updated)
	billing_client.consume_purchase_response.connect(_on_consume_response)
	# Rozpocznij połączenie
	billing_client.start_connection()

func _on_billing_connected() -> void:
	print("Billing: Połączono!")
	# Pobierz informacje o produktach
	var product_ids := PRODUCT_IDS.keys()
	billing_client.query_product_details(product_ids, BillingClient.ProductType.INAPP)

func _on_billing_disconnected() -> void:
	print("Billing: Rozłączono")

func _on_billing_connect_error(response_code: int, debug_message: String) -> void:
	print("Billing Error: ", response_code, " - ", debug_message)

func _on_product_details_response(query_result: Dictionary) -> void:
	if query_result.response_code == BillingClient.BillingResponseCode.OK:
		print("Billing: Pobrano produkty")
		for product in query_result.product_details:
			products[product.product_id] = product
			print("  → ", product.product_id)
	else:
		print("Billing: Błąd pobierania produktów - ", query_result.debug_message)

# === PURCHASE HANDLERS ===
func _on_1_button_pressed() -> void:
	_purchase_diamonds("2137quantum_spark")

func _on_2_button_pressed() -> void:
	_purchase_diamonds("2137photon_surge")

func _on_3_button_pressed() -> void:
	_purchase_diamonds("2137graviton_flux")

func _on_4_button_pressed() -> void:
	_purchase_diamonds("2137singularity")

func _purchase_diamonds(product_id: String) -> void:
	if not billing_client or not billing_client.is_ready():
		print("Billing: Nie gotowy do zakupu")
		_show_error_popup("Sklep nie jest gotowy. Spróbuj ponownie.")
		return
	
	if not products.has(product_id):
		print("Billing: Produkt nieznany - ", product_id)
		_show_error_popup("Produkt niedostępny.")
		return
	
	AudioManager.play_menu_open()
	print("Billing: Uruchamianie zakupu - ", product_id)
	
	var result = billing_client.purchase(product_id)
	if result.response_code != BillingClient.BillingResponseCode.OK:
		print("Billing: Błąd uruchomienia zakupu - ", result.debug_message)
		_show_error_popup("Nie można rozpocząć zakupu.")

func _on_purchase_updated(result: Dictionary) -> void:
	if result.response_code == BillingClient.BillingResponseCode.OK:
		print("Billing: Zakup zaktualizowany")
		for purchase in result.purchases:
			_process_purchase(purchase)
	elif result.response_code == BillingClient.BillingResponseCode.USER_CANCELED:
		print("Billing: Użytkownik anulował zakup")
	else:
		print("Billing: Błąd zakupu - ", result.debug_message)
		_show_error_popup("Zakup nieudany.")

func _process_purchase(purchase: Dictionary) -> void:
	# Sprawdź stan zakupu
	if purchase.purchase_state == BillingClient.PurchaseState.PENDING:
		print("Billing: Zakup oczekuje na potwierdzenie")
		_show_info_popup("Zakup oczekuje na potwierdzenie płatności.")
		return
	
	if purchase.purchase_state != BillingClient.PurchaseState.PURCHASED:
		return
	
	# Znajdź, który produkt został zakupiony
	for product_id in purchase.product_ids:
		if PRODUCT_IDS.has(product_id):
			print("Billing: Przetwarzanie zakupu - ", product_id)
			
			# Consumable = może być kupione wielokrotnie
			billing_client.consume_purchase(purchase.purchase_token)
			# Nie dodawaj diamentów tutaj - czekaj na potwierdzenie consume

func _on_consume_response(result: Dictionary) -> void:
	if result.response_code == BillingClient.BillingResponseCode.OK:
		print("Billing: Zakup skonsumowany - ", result.token)
		
		# Teraz możemy przyznać diamenty
		_award_diamonds_for_token(result.token)
	else:
		print("Billing: Błąd konsumpcji - ", result.debug_message)
		# Spróbuj ponownie później lub zapisz token do ponownego przetworzenia

# Opcjonalnie: mapowanie token → product_id (jeśli chcesz trackować)
var pending_purchases := {}  # token: product_id

func _award_diamonds_for_token(purchase_token: String) -> void:
	# Jeśli trackowałeś zakupy, znajdź product_id
	if pending_purchases.has(purchase_token):
		var product_id = pending_purchases[purchase_token]
		_award_diamonds(product_id)
		pending_purchases.erase(purchase_token)
	else:
		# Fallback: znajdź ostatni zakup w historii
		# (w produkcji, lepiej trackować dokładnie)
		print("Billing: Nie można dopasować zakupu do produktu")

func _award_diamonds(product_id: String) -> void:
	if not PRODUCT_IDS.has(product_id):
		return
	
	var diamonds = PRODUCT_IDS[product_id].diamonds
	GameManager.diamonds += diamonds
	
	AudioManager.play_purchase_success()  # Jeśli masz taki dźwięk
	_show_success_popup("Otrzymano %d 💎!" % diamonds)
	
	print("Billing: Przyznano %d diamentów" % diamonds)

# === UI POPUPS (opcjonalne, zaimplementuj własne) ===
func _show_error_popup(message: String) -> void:
	# TODO: Pokaż popup z błędem
	print("ERROR: ", message)

func _show_info_popup(message: String) -> void:
	# TODO: Pokaż popup z informacją
	print("INFO: ", message)

func _show_success_popup(message: String) -> void:
	# TODO: Pokaż popup z sukcesem
	print("SUCCESS: ", message)

# --- Przejście do Menu ---
func _on_menu_button_pressed() -> void:
	AudioManager.play_menu_open()
	var next_scene := load(MainMenu)
	if next_scene:
		get_tree().change_scene_to_packed(next_scene)

# --- Przejście Back ---
func _on_back_button_pressed() -> void:
	AudioManager.play_menu_close()
	var main_scene := load(MainScene)
	if main_scene:
		get_tree().change_scene_to_packed(main_scene)

func _on_passive_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopCommonScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

func _on_boosts_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopBoostScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

func _on_click_button_pressed() -> void:
	AudioManager.play_menu_open()
	var scene := load(ShopClickScene)
	if scene:
		get_tree().change_scene_to_packed(scene)

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			AudioManager.play_menu_open()
			var scene := load(ShopCredit)
			
			if scene:
				get_tree().change_scene_to_packed(scene)
