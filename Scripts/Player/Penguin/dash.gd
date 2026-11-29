extends DashingState

@export var sliding_state: SlidingState

func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	return
func additional_process_physics_logic(delta:float) -> State:
	if(timerTimedout):
		if parent.is_on_floor() && Input.is_action_pressed("dash"):
			return sliding_state
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return
