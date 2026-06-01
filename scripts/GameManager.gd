# GameManager.gd
# Управляет основным игровым циклом и взаимодействиями.

extends Node

@onready var resource_manager = get_node("/root/ResourceManager")
@onready var law_generator = get_node("/root/LawGenerator")

signal law_generated(law_text)
signal game_over(message)
signal game_win(message)

# Обработчик кнопки "Принять закон"
func on_accept_law():
	var law_text = law_generator.generate_law()
	emit law_generated.emit(law_text)
	
	var consequences = law_generator.calculate_consequences(law_text)
	resource_manager.update_resource("budget", consequences.budget)
	resource_manager.update_resource("rating", consequences.rating)
	resource_manager.update_resource("hate", consequences.hate)
	
	# TODO: Проиграть звук "скрежет пилы"
	check_game_over()

# Обработчик кнопки "Голосовать"
func on_vote():
	# TODO: Запустить мини-таймер 3 секунды
	# TODO: Игрок должен успеть нажать «Уклониться», иначе в него летит предмет
	# TODO: Если не успел — ragdoll на 2 секунды, рейтинг -10
	# TODO: Если успел — рейтинг +5, бюджет +20000
	pass

# Обработчик кнопки "Уклониться"
func on_dodge():
	# TODO: Персонаж делает рывок в сторону (импульс 3.0 по оси X в случайном направлении)
	# TODO: Проиграть звук "свист"
	pass

# Обработчик кнопки "Взятка"
func on_bribe():
	var current_budget = resource_manager.get_all_resources().budget
	if current_budget >= 30000:
		resource_manager.update_resource("budget", -30000)
		resource_manager.update_resource("rating", 15)
		resource_manager.update_resource("hate", 10)
		# TODO: Проиграть звук "звон монет"
	else:
		print("Недостаточно средств для взятки!") # Временно, будет HUD сообщение
	check_game_over()

# Проверка условий окончания игры
func check_game_over():
	var resources = resource_manager.get_all_resources()
	if resources.rating <= 0:
		emit game_over.emit("Вас сняли с выборов. Game Over.")
	elif resources.hate >= 100:
		emit game_over.emit("РЕВОЛЮЦИЯ! Народ штурмует Думу! Game Over.")
	elif resources.budget >= 1000000:
		emit game_win.emit("Вы украли миллиард и сбежали в Лондон! ПОБЕДА!")
