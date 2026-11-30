class_name SugarGliderFallingState extends FallingState
@export var animation: AnimationRequester
@export var gliding_state: FallingState
func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	if oldState == gliding_state:
		pass
	else:
		animation.request_animation(animation_name, self, animal)
	#parent.velocity.y = 0
	return
func additional_process_physics_logic(delta:float) -> State:
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return
