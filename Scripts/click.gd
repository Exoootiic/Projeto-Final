extends Control

func _ready() -> void:
	update_money_display()
	update_buildings_display()

func _on_texture_button_pressed() -> void:
	GameManager.money += GameManager.click_value
	update_money_display()

func _on_passive_income_timer_timeout() -> void:
	GameManager.collect_passive_income()
	update_money_display()

func update_money_display() -> void:
	$Label.text = str(GameManager.money)

func update_buildings_display() -> void:
	# Verificar se a fábrica foi comprada
	if GameManager.factory_owned:
		$BuildingPlaceholder.visible = true
	else:
		$BuildingPlaceholder.visible = false
	
		# Verificar Restaurante
	if GameManager.restaurant_owned:
		$RestaurantPlaceholder.visible = true
	else:
		$RestaurantPlaceholder.visible = false
		
	# Verificar Escola
	if GameManager.school_owned:
		$SchoolPlaceholder.visible = true
	else:
		$SchoolPlaceholder.visible = false
	
	# Verificar Shopping
	if GameManager.shopping_owned:
		$ShoppingPlaceholder.visible = true
	else:
		$ShoppingPlaceholder.visible = false

	$HospitalPlaceholder.visible = GameManager.hospital_owned
	$StadiumPlaceholder.visible = GameManager.stadium_owned
	$CinemaPlaceholder.visible = GameManager.cinema_owned

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Upgrades.tscn")

func _on_shop_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Buildings.tscn")


func _on_settings_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Settings.tscn")

func _on_rebirth_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Rebirth.tscn")
