extends Node

signal law_generated(law_text)
signal game_over(message)
signal game_win(message)

func on_accept_law():
	var law_text = LawGenerator.generate_law()
	law_generated.emit(law_text)
	
	var consequences = LawGenerator.calculate_consequences(law_text)
	ResourceManager.update_resource("budget", consequences["budget"])
	ResourceManager.update_resource("rating", consequences["rating"])
	ResourceManager.update_resource("hate", consequences["hate"])
	
	check_game_over()

func on_bribe():
	var resources = ResourceManager.get_all_resources()
	if resources["budget"] >= 30000:
		ResourceManager.update_resource("budget", -30000)
		ResourceManager.update_resource("rating", 15)
		ResourceManager.update_resource("hate", 10)
	check_game_over()

func check_game_over():
	var resources = ResourceManager.get_all_resources()
	if resources["rating"] <= 0:
		game_over.emit("Вас сняли с выборов. Game Over.")
	elif resources["hate"] >= 100:
		game_over.emit("РЕВОЛЮЦИЯ! Game Over.")
	elif resources["budget"] >= 1000000:
		game_win.emit("Вы украли миллиард! ПОБЕДА!")
