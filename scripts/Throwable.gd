# Throwable.gd
# Скрипт для летящих предметов.

extends RigidBody3D

func _ready():
	# При спавне летим в сторону игрока
	var player = get_tree().get_nodes_in_group("player")
	if player.size() > 0:
		var dir = (player[0].global_position - global_position).normalized()
		apply_central_impulse(dir * randf_range(5.0, 10.0))
	
	# Подключаем сигнал столкновения
	body_entered.connect(_on_body_entered)
	
	# Удаляем через 5 секунд, если никуда не попали
	await get_tree().create_timer(5.0).timeout
	queue_free()

func _on_body_entered(body):
	if body.is_in_group("player"):
		# Если попали в игрока — активируем рэгдолл
		var ragdoll_manager = get_node_or_null("/root/RagdollManager")
		if ragdoll_manager:
			ragdoll_manager.enable_ragdoll(body)
		queue_free()
