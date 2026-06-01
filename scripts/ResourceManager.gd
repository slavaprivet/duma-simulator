# ResourceManager.gd
# Управляет игровыми ресурсами: бюджет, рейтинг, ненависть, бодрость.

extends Node

# Переменные ресурсов
var budget: float = 100000.0
var rating: float = 50.0
var hate: float = 10.0
var energy: float = 100.0

signal resources_updated(resource_name, new_value)

# Изменяет ресурс на указанную величину
func update_resource(name: String, amount: float) -> float:
	match name:
		"budget":
			budget += amount
			budget = max(0.0, budget) # Бюджет не может быть отрицательным
		"rating":
			rating += amount
			rating = clamp(rating, 0.0, 100.0) # Рейтинг от 0 до 100
		"hate":
			hate += amount
			hate = clamp(hate, 0.0, 100.0) # Ненависть от 0 до 100
		"energy":
			energy += amount
			energy = clamp(energy, 0.0, 100.0) # Бодрость от 0 до 100
		_:
			push_error("Попытка обновить несуществующий ресурс: ", name)
			return -1.0

	emit resources_updated.emit(name, get(name))
	return get(name)

# Возвращает словарь со всеми текущими значениями ресурсов
func get_all_resources() -> Dictionary:
	return {
		"budget": budget,
		"rating": rating,
		"hate": hate,
		"energy": energy
	}
