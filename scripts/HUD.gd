extends CanvasLayer

@onready var budget_label = $TopPanel/BudgetLabel
@onready var rating_label = $TopPanel/RatingLabel
@onready var hate_label = $TopPanel/HateLabel
@onready var energy_label = $TopPanel/EnergyLabel
@onready var law_text_label = $LawDisplay/LawText

func _ready():
	# Подключаем сигналы
	ResourceManager.resources_updated.connect(_on_resources_updated)
	GameManager.law_generated.connect(_on_law_generated)
	
	# Подключаем кнопки
	$BottomPanel/AcceptButton.pressed.connect(_on_accept_pressed)
	$BottomPanel/BribeButton.pressed.connect(_on_bribe_pressed)
	
	# Инициализируем значения
	_update_all_labels()

func _on_accept_pressed():
	GameManager.on_accept_law()

func _on_bribe_pressed():
	GameManager.on_bribe()

func _on_resources_updated(_name, _value):
	_update_all_labels()

func _on_law_generated(text):
	law_text_label.text = text

func _update_all_labels():
	var res = ResourceManager.get_all_resources()
	budget_label.text = "Бюджет: " + str(int(res["budget"])) + " руб."
	rating_label.text = "Рейтинг: " + str(int(res["rating"])) + "%"
	hate_label.text = "Ненависть: " + str(int(res["hate"])) + "%"
	energy_label.text = "Бодрость: " + str(int(res["energy"])) + "%"
