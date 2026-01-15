extends Node2D

@onready var NameLabel     : Label   = $"Click1/VBoxContainer/Click Price1"

@onready var PriceLabel    : Label   = $"Click1/VBoxContainer2/Click Price1"
@onready var DiamondsLabel : Label   = $"Click1/VBoxContainer/Click Price2"

@onready var BuyButton     : Button  = $Click1/VBoxContainer2/MarginContainer/Button

var product_id: String = ""

func load_item(product_id: String, item_name: String, item_price: float, diamonds: int, buy_callback: Callable) -> void:
	product_id = product_id

	NameLabel.text = item_name
	PriceLabel.text = "$%.2f pln" % item_price
	DiamondsLabel.text = "%d" % diamonds
	
	BuyButton.pressed.connect(buy_callback)
