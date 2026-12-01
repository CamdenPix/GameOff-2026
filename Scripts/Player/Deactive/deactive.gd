@icon("res://assets/chip-svgrepo-com.svg")
class_name DeactiveState extends State

func process_input(event: InputEvent) -> State:
	
	return
func process_frame(delta: float) -> State:
	return null
func process_physics(delta: float) -> State:
	return null

func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	return
func additional_process_physics_logic(delta:float) -> State:
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return
