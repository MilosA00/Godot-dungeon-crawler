class_name Walk extends State

func physics_update(_delta: float) -> void:
	
	var direction = player.move()
	var player_move = player.velocity
	player_move.y = 0
	player_move = player_move.lerp(direction * player.speed if direction != Vector3.ZERO else Vector3.ZERO, player.accel * _delta)
	player.velocity.x = player_move.x
	player.velocity.z = player_move.z
	
	player.move_and_slide()
	
	
	if player_move.is_zero_approx():
		state_machine.change_state("Idle")
		print("Idle")
		
	if Input.is_action_just_pressed("jump"):
		state_machine.change_state("Jump")
		print("Jump")	
