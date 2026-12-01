@icon("res://assets/chip-svgrepo-com.svg")
extends DeactiveState
signal respawn
var spawn_attempt: bool = false
func enter(oldState: State) -> void:
	#parent.animations.play(animation_name)
	spawn_attempt =false
	pass

func exit(newState: State) -> void:
	spawn_attempt =false
	pass

func process_input(event: InputEvent) -> State:
	if spawn_attempt == false:
		respawn.emit()
		spawn_attempt = true
	return null

func process_frame(delta: float) -> State:
	return null

func process_physics(delta: float) -> State:
	return null
