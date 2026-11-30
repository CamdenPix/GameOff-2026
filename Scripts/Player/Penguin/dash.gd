extends DashingState

@export var sliding_state: SlidingState
@export var idle_state: IdleState
func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	return
func additional_process_physics_logic(delta:float) -> State:
	if(timerTimedout):
		if parent.is_on_floor() && Input.is_action_pressed("dash"):
			return sliding_state
		if parent.is_on_floor():
			return idle_state
		else:
			return falling_state
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return


### NEED TO OVERWRITE THIS FUNCTION OR THERE WILL BE A RACE CONDITION 
func process_frame(delta: float) -> State:
	var possible_state : State = additional_process_frame_logic(delta)
	if possible_state:
		return possible_state
	return null
