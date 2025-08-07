class_name Jump extends State



func physics_update(_delta: float) -> void:

	if player.is_on_floor():
		player.velocity.y = 0
		player.velocity.y = player.jump_impulse
	else:
		player.velocity.y -= player.gravity * _delta
		
	player.move_and_slide()
	
	if player.direction.is_zero_approx() && player.is_on_floor():
		state_machine.change_state("walk")
		print("Walk")
	elif player.is_on_floor():
		state_machine.change_state("idle")
		print("Idle")
			
	
	
