
extends Control

var money = 0
var passive_income = 1

func _ready() -> void:
	$Label.text = str(money)

func _process(delta: float) -> void:
	pass

func _on_texture_button_pressed() -> void:
	money += 1
	update_money_display()

func _on_passive_income_timer_timeout() -> void:
	money += passive_income
	update_money_display()

func update_money_display() -> void:
	$Label.text = str(money)
