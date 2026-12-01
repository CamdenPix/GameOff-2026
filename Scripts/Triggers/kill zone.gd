class_name KillZone extends PlayerTrigger

func use_enter_trigger(body:Node2D) -> void:
	if body is Player:
		body.die()
		pass
	
func use_exit_trigger(body:Node2D) -> void:
	if body is Player:
		pass
