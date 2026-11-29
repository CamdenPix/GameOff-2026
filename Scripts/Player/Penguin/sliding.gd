@icon("res://assets/chip-svgrepo-com.svg")
class_name SlidingState extends State
@export var walking_state: WalkingState
@export var jumping_state: JumpingState

func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("jump"):
		return jumping_state
	if Input.is_action_just_released("dash"):
		return walking_state
	return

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
