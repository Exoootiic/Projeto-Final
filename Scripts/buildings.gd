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

func _on_restaurant_button_pressed() -> void:

	# Verificar se já foi comprado
	if GameManager.restaurant_owned:
		$StatusLabel.text = "Já compraste o Restaurante!"
		return

	# Verificar dinheiro disponível
	if GameManager.money >= GameManager.restaurant_cost:
		# Retirar dinheiro
		GameManager.money -= GameManager.restaurant_cost
		# Aumentar rendimento passivo
		GameManager.passive_income += GameManager.restaurant_income
		# Registar compra
		GameManager.restaurant_owned = true
		$StatusLabel.text = "Restaurante comprado com sucesso!"
		update_shop()

	else:
		$StatusLabel.text = "Não tens dinheiro suficiente!"

func _on_school_button_pressed() -> void:

	# Verificar se já foi comprada
	if GameManager.school_owned:
		$StatusLabel.text = "Já compraste a Escola!"
		return

	# Verificar dinheiro disponível
	if GameManager.money >= GameManager.school_cost:
		# Retirar dinheiro
		GameManager.money -= GameManager.school_cost
		# Aumentar rendimento passivo
		GameManager.passive_income += GameManager.school_income
		# Registar compra
		GameManager.school_owned = true
		$StatusLabel.text = "Escola comprada com sucesso!"
		update_shop()

	else:
		$StatusLabel.text = "Não tens dinheiro suficiente!"

func _on_shopping_button_pressed() -> void:
	if GameManager.shopping_owned:
		$StatusLabel.text = "Já compraste o Shopping!"
		return

	if GameManager.money < GameManager.shopping_cost:
		$StatusLabel.text = "Não tens dinheiro suficiente!"
		return

	GameManager.money -= GameManager.shopping_cost
	GameManager.passive_income += GameManager.shopping_income
	GameManager.shopping_owned = true

	$StatusLabel.text = "Shopping comprado com sucesso!"
	update_shop()

func _on_hospital_button_pressed() -> void:
	if GameManager.hospital_owned:
		$StatusLabel.text = "Já compraste o Hospital!"
		return

	if GameManager.money < GameManager.hospital_cost:
		$StatusLabel.text = "Não tens dinheiro suficiente!"
		return

	GameManager.money -= GameManager.hospital_cost
	GameManager.passive_income += GameManager.hospital_income
	GameManager.hospital_owned = true
	$StatusLabel.text = "Hospital comprado com sucesso!"
	update_shop()

func _on_stadium_button_pressed() -> void:
	if GameManager.stadium_owned:
		$StatusLabel.text = "Já compraste o Estádio!"
		return

	if GameManager.money < GameManager.stadium_cost:
		$StatusLabel.text = "Não tens dinheiro suficiente!"
		return

	GameManager.money -= GameManager.stadium_cost
	GameManager.passive_income += GameManager.stadium_income
	GameManager.stadium_owned = true
	$StatusLabel.text = "Estádio comprado com sucesso!"
	update_shop()

func _on_cinema_button_pressed() -> void:
	if GameManager.cinema_owned:
		$StatusLabel.text = "Já compraste o Cinema!"
		return

	if GameManager.money < GameManager.cinema_cost:
		$StatusLabel.text = "Não tens dinheiro suficiente!"
		return

	GameManager.money -= GameManager.cinema_cost
	GameManager.passive_income += GameManager.cinema_income
	GameManager.cinema_owned = true
	$StatusLabel.text = "Cinema comprado com sucesso!"
	update_shop()

func update_shop() -> void:

	if GameManager.factory_owned:
		$FactoryButton.text = "Fábrica - Comprada"
		$FactoryButton.disabled = true

	else:
		$FactoryButton.text = "Comprar Fábrica (50€)"
		$FactoryButton.disabled = false
		
	if GameManager.restaurant_owned:
		$RestaurantButton.text = "Restaurante - Comprado"
		$RestaurantButton.disabled = true
	else:
		$RestaurantButton.text = "Comprar Restaurante (150€)"
		$RestaurantButton.disabled = false

	if GameManager.school_owned:
		$SchoolButton.text = "Escola - Comprada"
		$SchoolButton.disabled = true
	else:
		$SchoolButton.text = "Comprar Escola (500€)"
		$SchoolButton.disabled = false
	
	if GameManager.shopping_owned:
		$ShoppingButton.text = "Shopping - Comprado"
		$ShoppingButton.disabled = true
	else:
		$ShoppingButton.text = "Comprar Shopping (1500€)"
		$ShoppingButton.disabled = false

	if GameManager.hospital_owned:
		$HospitalButton.text = "Hospital - Comprado"
		$HospitalButton.disabled = true
	else:
		$HospitalButton.text = "Comprar Hospital (" + str(GameManager.hospital_cost) + "€)"
		$HospitalButton.disabled = false

	if GameManager.stadium_owned:
		$StadiumButton.text = "Estádio - Comprado"
		$StadiumButton.disabled = true
	else:
		$StadiumButton.text = "Comprar Estádio (" + str(GameManager.stadium_cost) + "€)"
		$StadiumButton.disabled = false

	if GameManager.cinema_owned:
		$CinemaButton.text = "Cinema - Comprado"
		$CinemaButton.disabled = true
	else:
		$CinemaButton.text = "Comprar Cinema (" + str(GameManager.cinema_cost) + "€)"
		$CinemaButton.disabled = false

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Main.tscn")

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
