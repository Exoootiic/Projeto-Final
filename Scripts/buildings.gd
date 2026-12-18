extends Control

func _ready() -> void:
	update_shop()


func _on_building_button_pressed() -> void:

	if GameManager.factory_owned:
		$StatusLabel.text = "Já compraste este edifício!"
		return

	if GameManager.money >= GameManager.factory_cost:

		GameManager.money -= GameManager.factory_cost

		GameManager.passive_income += GameManager.factory_income

		GameManager.factory_owned = true

		$StatusLabel.text = "Fábrica comprada com sucesso!"

		update_shop()

	else:
		$StatusLabel.text = "Não tens dinheiro suficiente!"


func update_shop() -> void:

	if GameManager.factory_owned:
		$BuildingButton.text = "Fábrica - Comprada"
		$BuildingButton.disabled = true

	else:
		$BuildingButton.text = "Comprar Fábrica (50€)"
		$BuildingButton.disabled = false


func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Main.tscn")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
