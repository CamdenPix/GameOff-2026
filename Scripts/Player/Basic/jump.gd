@abstract
@icon("res://assets/chip-svgrepo-com.svg")
class_name JumpingState extends State

@export var falling_state: FallingState
@export var dashing_state: DashingState
@export var movement_and_data: MovementAndData
func enter(oldState: State) -> void:
	#parent.animations.play(animation_name)
	additional_enter_logic(oldState)
	parent.velocity.y = -animal.Jump_Velocity
	pass

func exit(newState: State) -> void:
	additional_exit_logic(newState)
	pass

func process_input(event: InputEvent) -> State:
	if Input.is_action_just_pressed("dash") && Globals.dash <= 0:
		return dashing_state
	var possible_state : State = additional_process_input_logic(event)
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
		movement_and_data.move(delta, animal)
	else:
		var dir = 1 if parent.velocity.x > 0 else -1
		var slowdown_coefficent = 1 if abs(dir+raw_input.x) > 1 else 7*(1+abs(raw_input.x))
		parent.velocity.x -= (animal.Air_Friction * slowdown_coefficent) * delta * dir
	
	if parent.velocity.y + animal.Jump_Gravity * delta < 0 && Input.is_action_pressed("jump"):
		parent.velocity.y += animal.Jump_Gravity * delta
		#print(Jump_Gravity, parent.velocity)
	else:
		parent.velocity.y *= .4
		return falling_state
	
	return possible_state
@abstract func additional_exit_logic(newState: State) -> void
@abstract func additional_enter_logic(oldState: State) -> void
@abstract func additional_process_physics_logic(delta:float) -> State
@abstract func additional_process_frame_logic(delta:float) -> State
@abstract func additional_process_input_logic(event: InputEvent) -> State
