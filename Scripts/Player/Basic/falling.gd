@abstract
@icon("res://assets/chip-svgrepo-com.svg")
class_name FallingState extends State

@export var landing_state: LandingState
@export var dashing_state: DashingState
@export var movement_and_data: MovementAndData
var released: bool = false
func enter(oldState: State) -> void:
	additional_enter_logic(oldState)
	if oldState is JumpingState:
		released = oldState.released
	
	#parent.animations.play(animation_name)
	
	pass

func exit(newState: State) -> void:
	additional_exit_logic(newState)
	released = false
	pass

func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("dash") && Globals.dash <= 0:
		return dashing_state
	var possible_state : State =additional_process_input_logic(event)
	if possible_state:
		return possible_state
	return null

func process_frame(delta: float) -> State:
	var possible_state : State = additional_process_frame_logic(delta)
	if possible_state:
		return possible_state
	return null


func process_physics(delta: float) -> State:
	var possible_state : State = additional_process_physics_logic(delta)
	if possible_state:
		return possible_state
	
	var raw_input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).limit_length(1.0) 
	
	if abs(parent.velocity.x) <= animal.Ground_Max_Speed:
		movement_and_data.air_move(delta, animal)
	else:
		var dir = 1 if parent.velocity.x > 0 else -1
		var slowdown_coefficent = 1 if abs(dir+raw_input.x) > 1 else 7*(1+abs(raw_input.x))
		parent.velocity.x -= (animal.Air_Friction * slowdown_coefficent) * delta * dir
		
	parent.velocity.y += animal.Fall_Gravity * delta
	if parent.is_on_floor():
		return landing_state
	return null
@abstract func additional_exit_logic(newState: State) -> void
@abstract func additional_enter_logic(oldState: State) -> void
@abstract func additional_process_physics_logic(delta:float) -> State
@abstract func additional_process_frame_logic(delta:float) -> State
@abstract func additional_process_input_logic(event: InputEvent) -> State
