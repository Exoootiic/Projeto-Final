extends Control

func _ready() -> void:
	update_upgrades_display()


func update_upgrades_display() -> void:

	# Verificar se a fábrica foi comprada
	if GameManager.factory_owned:

		$FactoryUpgradePanel.visible = true

		$FactoryUpgradePanel/FactoryName.text = "Fábrica"

		$FactoryUpgradePanel/FactoryLevel.text = "Nível: " + str(GameManager.factory_level)

		$FactoryUpgradePanel/FactoryIncome.text = "Rendimento: +" + str(GameManager.factory_income) + "€/s"

		$FactoryUpgradePanel/UpgradeButton.text = "Melhorar (" + str(GameManager.factory_upgrade_cost) + "€)"

	else:

		$FactoryUpgradePanel.visible = false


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

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Clicker.tscn")
