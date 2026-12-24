extends Control

func _ready() -> void:
	update_display()


func update_display() -> void:
	%RequiredMoney.text = "Dinheiro necessário: " + str(GameManager.get_rebirth_cost()) + " €"
	%CurrentMoney.text = "Saldo atual: " + str(GameManager.money) + " €"
	%CurrentBonus.text = "Bónus atual: +" + str(GameManager.get_rebirth_bonus_percent()) + "% (" + str(GameManager.rebirth_count) + " rebirths)"
	%NextBonus.text = "Bónus após rebirth: +" + str(GameManager.get_rebirth_bonus_percent() + GameManager.REBIRTH_BONUS_PERCENT) + "%"
	%ConfirmButton.disabled = GameManager.money < GameManager.get_rebirth_cost()
	if %ConfirmButton.disabled:
		%StatusLabel.text = "Ainda não tens dinheiro suficiente."
	else:
		%StatusLabel.text = ""


func _on_confirm_pressed() -> void:
	var result = GameManager.try_rebirth()
	if result == OK:
		get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
	elif result == ERR_UNAVAILABLE:
		update_display()
	else:
		%StatusLabel.text = "Não foi possível guardar o rebirth. O progresso foi mantido."


func _on_cancel_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
