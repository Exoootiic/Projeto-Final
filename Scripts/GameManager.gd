extends Node

const REBIRTH_BASE_COST = 100000
const REBIRTH_BONUS_PERCENT = 25
const REBIRTH_SAVE_PATH = "user://rebirth.cfg"

const STARTING_CLICK_UPGRADE_COST = 25
const STARTING_FACTORY_INCOME = 2
const STARTING_FACTORY_UPGRADE_COST = 100
const STARTING_RESTAURANT_INCOME = 5
const STARTING_RESTAURANT_UPGRADE_COST = 200
const STARTING_SCHOOL_INCOME = 12
const STARTING_SCHOOL_UPGRADE_COST = 500
const STARTING_SHOPPING_INCOME = 30
const STARTING_SHOPPING_UPGRADE_COST = 1000
const STARTING_HOSPITAL_INCOME = 75
const STARTING_HOSPITAL_UPGRADE_COST = 3000
const STARTING_STADIUM_INCOME = 200
const STARTING_STADIUM_UPGRADE_COST = 9000
const STARTING_CINEMA_INCOME = 600
const STARTING_CINEMA_UPGRADE_COST = 27000

var money = 0
var passive_income = 0
var rebirth_count = 0
var passive_income_remainder = 0
var _rebirth_save_path: String = REBIRTH_SAVE_PATH

# Melhorias do clique
var click_value = 1
var click_level = 0
var click_upgrade_cost = STARTING_CLICK_UPGRADE_COST
var click_upgrade_amount = 1

var factory_owned = false
var factory_cost = 50
var factory_income = STARTING_FACTORY_INCOME

var factory_level = 0
var factory_upgrade_cost = STARTING_FACTORY_UPGRADE_COST
var factory_upgrade_income = 2

# Dados do Restaurante
var restaurant_owned = false
var restaurant_cost = 150
var restaurant_income = STARTING_RESTAURANT_INCOME

# Melhorias do Restaurante
var restaurant_level = 0
var restaurant_upgrade_cost = STARTING_RESTAURANT_UPGRADE_COST
var restaurant_upgrade_income = 3

# Dados da Escola
var school_owned = false
var school_cost = 500
var school_income = STARTING_SCHOOL_INCOME

# Melhorias da Escola
var school_level = 0
var school_upgrade_cost = STARTING_SCHOOL_UPGRADE_COST
var school_upgrade_income = 5

# Dados do Shopping
var shopping_owned = false
var shopping_cost = 1500
var shopping_income = STARTING_SHOPPING_INCOME

# Melhorias do Shopping
var shopping_level = 0
var shopping_upgrade_cost = STARTING_SHOPPING_UPGRADE_COST
var shopping_upgrade_income = 10

# Dados do Hospital
var hospital_owned = false
var hospital_cost = 5000
var hospital_income = STARTING_HOSPITAL_INCOME

# Melhorias do Hospital
var hospital_level = 0
var hospital_upgrade_cost = STARTING_HOSPITAL_UPGRADE_COST
var hospital_upgrade_income = 25

# Dados do Estádio
var stadium_owned = false
var stadium_cost = 15000
var stadium_income = STARTING_STADIUM_INCOME

# Melhorias do Estádio
var stadium_level = 0
var stadium_upgrade_cost = STARTING_STADIUM_UPGRADE_COST
var stadium_upgrade_income = 75

# Dados do Cinema
var cinema_owned = false
var cinema_cost = 45000
var cinema_income = STARTING_CINEMA_INCOME

# Melhorias do Cinema
var cinema_level = 0
var cinema_upgrade_cost = STARTING_CINEMA_UPGRADE_COST
var cinema_upgrade_income = 225


func _ready() -> void:
	_load_rebirth_count()


func get_rebirth_cost() -> int:
	return REBIRTH_BASE_COST * (rebirth_count + 1)


func get_rebirth_bonus_percent() -> int:
	return rebirth_count * REBIRTH_BONUS_PERCENT


func format_passive_income(base_income: int) -> String:
	var hundredths = base_income * (100 + get_rebirth_bonus_percent())
	if hundredths % 100 == 0:
		return str(int(hundredths / 100.0))
	return ("%.2f" % (hundredths / 100.0)).trim_suffix("0").replace(".", ",")


func collect_passive_income() -> void:
	# Guardar os cêntimos para que os bónus fracionários não se percam.
	var hundredths = passive_income * (100 + get_rebirth_bonus_percent()) + passive_income_remainder
	money += int(hundredths / 100.0)
	passive_income_remainder = hundredths % 100


func try_rebirth() -> Error:
	if money < get_rebirth_cost():
		return ERR_UNAVAILABLE

	var next_count = rebirth_count + 1
	var config = ConfigFile.new()
	config.set_value("rebirth", "count", next_count)
	var result = config.save(_rebirth_save_path)
	if result != OK:
		return result

	rebirth_count = next_count
	_reset_progress()
	return OK


func _load_rebirth_count() -> void:
	var config = ConfigFile.new()
	if config.load(_rebirth_save_path) != OK:
		return
	var saved_count = config.get_value("rebirth", "count", 0)
	if saved_count is int and saved_count >= 0:
		rebirth_count = saved_count


func _reset_progress() -> void:
	money = 0
	passive_income = 0
	passive_income_remainder = 0
	click_value = 1
	click_level = 0
	click_upgrade_cost = STARTING_CLICK_UPGRADE_COST

	factory_owned = false
	factory_level = 0
	factory_income = STARTING_FACTORY_INCOME
	factory_upgrade_cost = STARTING_FACTORY_UPGRADE_COST

	restaurant_owned = false
	restaurant_level = 0
	restaurant_income = STARTING_RESTAURANT_INCOME
	restaurant_upgrade_cost = STARTING_RESTAURANT_UPGRADE_COST

	school_owned = false
	school_level = 0
	school_income = STARTING_SCHOOL_INCOME
	school_upgrade_cost = STARTING_SCHOOL_UPGRADE_COST

	shopping_owned = false
	shopping_level = 0
	shopping_income = STARTING_SHOPPING_INCOME
	shopping_upgrade_cost = STARTING_SHOPPING_UPGRADE_COST

	hospital_owned = false
	hospital_level = 0
	hospital_income = STARTING_HOSPITAL_INCOME
	hospital_upgrade_cost = STARTING_HOSPITAL_UPGRADE_COST

	stadium_owned = false
	stadium_level = 0
	stadium_income = STARTING_STADIUM_INCOME
	stadium_upgrade_cost = STARTING_STADIUM_UPGRADE_COST

	cinema_owned = false
	cinema_level = 0
	cinema_income = STARTING_CINEMA_INCOME
	cinema_upgrade_cost = STARTING_CINEMA_UPGRADE_COST
