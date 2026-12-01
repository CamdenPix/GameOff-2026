class_name SugarGliderGlidingState extends FallingState

@export var falling_state: FallingState
@export_category("Movement Parameters")

@export var Air_Friction:float = 20.0



@export var fake_animal: ChildStateMachine
#var AirSpeed: float = 7.5
#var MaxAirSpeed: float = 50.0
#var Jump_Velocity: float = 5.0
#var Jump_Gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
#var Fall_Gravity: float = 5.0
#var Ground_Acceleration: float = 20.0

func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	#parent.velocity.y = 0
	return
func additional_process_physics_logic(delta:float) -> State:
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return

func process_physics(delta: float) -> State:
	if Input.is_action_just_released("jump"):
		return falling_state
	var possible_state : State = additional_process_physics_logic(delta)
	if possible_state:
		return possible_state
	
	var raw_input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).limit_length(1.0) 
	
	if abs(parent.velocity.x) <= animal.Ground_Max_Speed:
		movement_and_data.air_move(delta, fake_animal)
	else:
		var dir = 1 if parent.velocity.x > 0 else -1
		var slowdown_coefficent = 1 if abs(dir+raw_input.x) > 1 else 7*(1+abs(raw_input.x))
		parent.velocity.x -= (Air_Friction * slowdown_coefficent) * delta * dir
		
	parent.velocity.y += fake_animal.Fall_Gravity * delta
	if parent.is_on_floor():
		return landing_state
	return null
