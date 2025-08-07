class_name Player extends CharacterBody3D

@export var speed = 5.0
@export var jump_impulse : float = 4.5
@export var gravity      : float = ProjectSettings.get_setting("physics/3d/default_gravity")
@export var accel : float = 10.0
var input_direction = Vector2.ZERO
var direction = Vector3.ZERO
@onready var state_machine = $StateMachine
@onready var player_skin = $PlayerSkin
@onready var camera_controller = $CameraController

func _physics_process(delta: float) -> void:
	#if is_on_floor():
		#velocity.y = 0
		#
	#else:
		#

	input_direction = Input.get_vector("move_left", "move_right", "move_forward", "move_backwards")
	
func jump() -> float:
	return 1.0
		
	
func move() -> Vector3:
	var camera_yaw = camera_controller.yaw
	var camera_basis = Basis(Vector3.UP, camera_yaw)
	
	var direction := (camera_basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()
	return direction
	#velocity.x = direction.x * speed
	#velocity.z = direction.z * speed
	#print(velocity.x)
		
