# PlayerController.gd
# Управляет движением игрока и камерой.

extends RigidBody3D

@export var move_speed: float = 5.0
@export var jump_force: float = 5.0
@export var mouse_sensitivity: float = 0.005

@onready var camera_pivot = $CameraPivot
@onready var camera = $CameraPivot/Camera3D

var is_ragdoll: bool = false
var look_angles: Vector2 = Vector2.ZERO

func _ready():
	# Блокируем курсор при зажатой ПКМ (реализуем в _input)
	pass

func _input(event):
	if is_ragdoll: return
	
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		look_angles.y -= event.relative.x * mouse_sensitivity
		look_angles.x -= event.relative.y * mouse_sensitivity
		look_angles.x = clamp(look_angles.x, -PI/4, PI/4)
		
		camera_pivot.rotation.x = look_angles.x
		rotation.y = look_angles.y

func _physics_process(delta):
	if is_ragdoll: return
	
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		linear_velocity.x = direction.x * move_speed
		linear_velocity.z = direction.z * move_speed
	else:
		linear_velocity.x = move_toward(linear_velocity.x, 0, move_speed)
		linear_velocity.z = move_toward(linear_velocity.z, 0, move_speed)
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		apply_central_impulse(Vector3.UP * jump_force)

# Упрощенная проверка на землю для RigidBody
func is_on_floor() -> bool:
	return abs(linear_velocity.y) < 0.1

func set_ragdoll(enabled: bool):
	is_ragdoll = enabled
	if enabled:
		axis_lock_angular_x = false
		axis_lock_angular_z = false
	else:
		axis_lock_angular_x = true
		axis_lock_angular_z = true
		rotation.x = 0
		rotation.z = 0
