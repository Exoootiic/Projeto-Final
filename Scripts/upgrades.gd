extends Control

func _ready() -> void:
	update_upgrades_display()


func update_upgrades_display() -> void:
	$ClickUpgradePanel/ClickValue.text = str(GameManager.click_value) + " €/clique"
	$ClickUpgradePanel/ClickLevel.text = "Nível: " + str(GameManager.click_level)
	$ClickUpgradePanel/ClickUpgradeButton.text = "Melhorar (" + str(GameManager.click_upgrade_cost) + "€)"

	# Verificar se a fábrica foi comprada
	if GameManager.factory_owned:
		$FactoryUpgradePanel.visible = true
		$FactoryUpgradePanel/FactoryName.text = "Fábrica"
		$FactoryUpgradePanel/FactoryLevel.text = "Nível: " + str(GameManager.factory_level)
		$FactoryUpgradePanel/FactoryIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.factory_income) + "€/s"
		$FactoryUpgradePanel/UpgradeButton.text = "Melhorar (" + str(GameManager.factory_upgrade_cost) + "€)"

	else:
		$FactoryUpgradePanel.visible = false

	# Verificar se o Restaurante foi comprado
	if GameManager.restaurant_owned:
		$RestaurantUpgradePanel.visible = true
		$RestaurantUpgradePanel/RestaurantName.text = "Restaurante"
		$RestaurantUpgradePanel/RestaurantLevel.text = "Nível: " + str(GameManager.restaurant_level)
		$RestaurantUpgradePanel/RestaurantIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.restaurant_income) + "€/s"
		$RestaurantUpgradePanel/RestaurantUpgradeButton.text = "Melhorar (" + str(GameManager.restaurant_upgrade_cost) + "€)"

	else:
		$RestaurantUpgradePanel.visible = false
		
	# Verificar se a Escola foi comprada
	if GameManager.school_owned:
		$SchoolUpgradePanel.visible = true
		$SchoolUpgradePanel/SchoolName.text = "Escola"
		$SchoolUpgradePanel/SchoolLevel.text = "Nível: " + str(GameManager.school_level)
		$SchoolUpgradePanel/SchoolIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.school_income) + "€/s"
		$SchoolUpgradePanel/SchoolUpgradeButton.text = "Melhorar (" + str(GameManager.school_upgrade_cost) + "€)"

	else:
		$SchoolUpgradePanel.visible = false
	
	# Verificar se o Shopping foi comprado
	if GameManager.shopping_owned:
		$ShoppingUpgradePanel.visible = true
		$ShoppingUpgradePanel/ShoppingName.text = "Shopping"
		$ShoppingUpgradePanel/ShoppingLevel.text = "Nível: " + str(GameManager.shopping_level)
		$ShoppingUpgradePanel/ShoppingIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.shopping_income) + "€/s"
		$ShoppingUpgradePanel/ShoppingUpgradeButton.text = "Melhorar (" + str(GameManager.shopping_upgrade_cost) + "€)"

	else:
		$ShoppingUpgradePanel.visible = false

	$HospitalUpgradePanel.visible = GameManager.hospital_owned
	if GameManager.hospital_owned:
		$HospitalUpgradePanel/HospitalName.text = "Hospital"
		$HospitalUpgradePanel/HospitalLevel.text = "Nível: " + str(GameManager.hospital_level)
		$HospitalUpgradePanel/HospitalIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.hospital_income) + "€/s"
		$HospitalUpgradePanel/HospitalUpgradeButton.text = "Melhorar (" + str(GameManager.hospital_upgrade_cost) + "€)"

	$StadiumUpgradePanel.visible = GameManager.stadium_owned
	if GameManager.stadium_owned:
		$StadiumUpgradePanel/StadiumName.text = "Estádio"
		$StadiumUpgradePanel/StadiumLevel.text = "Nível: " + str(GameManager.stadium_level)
		$StadiumUpgradePanel/StadiumIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.stadium_income) + "€/s"
		$StadiumUpgradePanel/StadiumUpgradeButton.text = "Melhorar (" + str(GameManager.stadium_upgrade_cost) + "€)"

	$CinemaUpgradePanel.visible = GameManager.cinema_owned
	if GameManager.cinema_owned:
		$CinemaUpgradePanel/CinemaName.text = "Cinema"
		$CinemaUpgradePanel/CinemaLevel.text = "Nível: " + str(GameManager.cinema_level)
		$CinemaUpgradePanel/CinemaIncome.text = "Rendimento: +" + GameManager.format_passive_income(GameManager.cinema_income) + "€/s"
		$CinemaUpgradePanel/CinemaUpgradeButton.text = "Melhorar (" + str(GameManager.cinema_upgrade_cost) + "€)"

func _on_click_upgrade_button_pressed() -> void:
	if GameManager.money < GameManager.click_upgrade_cost:
		$ClickUpgradePanel/ClickStatusLabel.text = "Dinheiro insuficiente!"
		return

	GameManager.money -= GameManager.click_upgrade_cost
	GameManager.click_level += 1
	GameManager.click_value += GameManager.click_upgrade_amount
	GameManager.click_upgrade_cost *= 2
	$ClickUpgradePanel/ClickStatusLabel.text = "Melhoria comprada!"
	update_upgrades_display()

func _on_upgrade_button_pressed() -> void:
	# Verificar se o jogador tem dinheiro suficiente
	if GameManager.money >= GameManager.factory_upgrade_cost:
		# Retirar o dinheiro
		GameManager.money -= GameManager.factory_upgrade_cost
		# Aumentar o nível da fábrica
		GameManager.factory_level += 1
		# Aumentar o rendimento passivo
		GameManager.passive_income += GameManager.factory_upgrade_income
		# Aumentar o rendimento próprio da fábrica
		GameManager.factory_income += GameManager.factory_upgrade_income
		# Aumentar o preço da próxima melhoria
		GameManager.factory_upgrade_cost *= 2
		$FactoryUpgradePanel/StatusLabel.text = "Melhoria comprada!"
		update_upgrades_display()
		
	else:
		$FactoryUpgradePanel/StatusLabel.text = "Dinheiro insuficiente!"

func _on_restaurant_upgrade_button_pressed() -> void:
	# Verificar dinheiro suficiente
	if GameManager.money >= GameManager.restaurant_upgrade_cost:
		# Retirar dinheiro
		GameManager.money -= GameManager.restaurant_upgrade_cost
		# Aumentar nível
		GameManager.restaurant_level += 1
		# Aumentar rendimento passivo
		GameManager.passive_income += GameManager.restaurant_upgrade_income
		# Atualizar rendimento do Restaurante
		GameManager.restaurant_income += GameManager.restaurant_upgrade_income
		# Aumentar preço da próxima melhoria
		GameManager.restaurant_upgrade_cost *= 2
		$RestaurantUpgradePanel/RestaurantStatusLabel.text = "Melhoria comprada!"
		update_upgrades_display()

	else:
		$RestaurantUpgradePanel/RestaurantStatusLabel.text = "Dinheiro insuficiente!"
		
func _on_school_upgrade_button_pressed() -> void:
	# Verificar dinheiro suficiente
	if GameManager.money >= GameManager.school_upgrade_cost:
		# Retirar dinheiro
		GameManager.money -= GameManager.school_upgrade_cost
		# Aumentar nível
		GameManager.school_level += 1
		# Aumentar rendimento passivo
		GameManager.passive_income += GameManager.school_upgrade_income
		# Atualizar rendimento da Escola
		GameManager.school_income += GameManager.school_upgrade_income
		# Aumentar preço da próxima melhoria
		GameManager.school_upgrade_cost *= 2
		$SchoolUpgradePanel/SchoolStatusLabel.text = "Melhoria comprada!"
		update_upgrades_display()

	else:
		$SchoolUpgradePanel/SchoolStatusLabel.text = "Dinheiro insuficiente!"
	
func _on_shopping_upgrade_button_pressed() -> void:
	# Verificar dinheiro suficiente
	if GameManager.money >= GameManager.shopping_upgrade_cost:
		# Retirar dinheiro
		GameManager.money -= GameManager.shopping_upgrade_cost
		# Aumentar nível
		GameManager.shopping_level += 1
		# Aumentar rendimento passivo
		GameManager.passive_income += GameManager.shopping_upgrade_income
		# Atualizar rendimento da Escola
		GameManager.shopping_income += GameManager.shopping_upgrade_income
		# Aumentar preço da próxima melhoria
		GameManager.shopping_upgrade_cost *= 2
		$ShoppingUpgradePanel/ShoppingStatusLabel.text = "Melhoria comprada!"
		update_upgrades_display()

	else:
		$ShoppingUpgradePanel/ShoppingStatusLabel.text = "Dinheiro insuficiente!"

func _on_hospital_upgrade_button_pressed() -> void:
	if not GameManager.hospital_owned:
		return

	if GameManager.money < GameManager.hospital_upgrade_cost:
		$HospitalUpgradePanel/HospitalStatusLabel.text = "Dinheiro insuficiente!"
		return

	GameManager.money -= GameManager.hospital_upgrade_cost
	GameManager.hospital_level += 1
	GameManager.passive_income += GameManager.hospital_upgrade_income
	GameManager.hospital_income += GameManager.hospital_upgrade_income
	GameManager.hospital_upgrade_cost *= 2
	$HospitalUpgradePanel/HospitalStatusLabel.text = "Melhoria comprada!"
	update_upgrades_display()

func _on_stadium_upgrade_button_pressed() -> void:
	if not GameManager.stadium_owned:
		return

	if GameManager.money < GameManager.stadium_upgrade_cost:
		$StadiumUpgradePanel/StadiumStatusLabel.text = "Dinheiro insuficiente!"
		return

	GameManager.money -= GameManager.stadium_upgrade_cost
	GameManager.stadium_level += 1
	GameManager.passive_income += GameManager.stadium_upgrade_income
	GameManager.stadium_income += GameManager.stadium_upgrade_income
	GameManager.stadium_upgrade_cost *= 2
	$StadiumUpgradePanel/StadiumStatusLabel.text = "Melhoria comprada!"
	update_upgrades_display()

func _on_cinema_upgrade_button_pressed() -> void:
	if not GameManager.cinema_owned:
		return

	if GameManager.money < GameManager.cinema_upgrade_cost:
		$CinemaUpgradePanel/CinemaStatusLabel.text = "Dinheiro insuficiente!"
		return

	GameManager.money -= GameManager.cinema_upgrade_cost
	GameManager.cinema_level += 1
	GameManager.passive_income += GameManager.cinema_upgrade_income
	GameManager.cinema_income += GameManager.cinema_upgrade_income
	GameManager.cinema_upgrade_cost *= 2
	$CinemaUpgradePanel/CinemaStatusLabel.text = "Melhoria comprada!"
	update_upgrades_display()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
