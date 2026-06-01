# RagdollManager.gd
# Управляет состоянием рэгдолла игрока.

extends Node

func enable_ragdoll(player: RigidBody3D, duration: float = 2.0):
	if player.has_method("set_ragdoll"):
		player.set_ragdoll(true)
		# Применяем случайный импульс для "смешного" падения
		player.apply_central_impulse(Vector3(randf_range(-2, 2), 2, randf_range(-2, 2)))
		
		await get_tree().create_timer(duration).timeout
		disable_ragdoll(player)

func disable_ragdoll(player: RigidBody3D):
	if player.has_method("set_ragdoll"):
		player.set_ragdoll(false)
