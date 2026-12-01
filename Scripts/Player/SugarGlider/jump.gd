class_name SugarGliderJumpingState extends JumpingState
@export var normal_falling_state: FallingState
func additional_exit_logic(newState: State) -> void:
	return
func additional_enter_logic(oldState: State) -> void:
	return
func additional_process_physics_logic(delta:float) -> State:
	if released:
		return normal_falling_state
	#print('yo')
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return
func process_physics(delta: float) -> State:
	var possible_state : State = additional_process_physics_logic(delta)
	if possible_state:
		return possible_state
		
	
		
	var raw_input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).limit_length(1.0)
		
		
	if Input.is_action_just_released("jump"):
		parent.velocity.y *= .4
		released = true
	if abs(parent.velocity.x) <= animal.Ground_Max_Speed:
		movement_and_data.air_move(delta, animal)
	else:
		var dir = 1 if parent.velocity.x > 0 else -1
		var slowdown_coefficent = 1 if abs(dir+raw_input.x) > 1 else 7*(1+abs(raw_input.x))
		parent.velocity.x -= (animal.Air_Friction * slowdown_coefficent) * delta * dir
	if parent.velocity.y<0:
		parent.velocity.y += animal.Jump_Gravity * delta
	else:
		parent.velocity.y = 0
		if released:
			return normal_falling_state
		if is_hanging == false:
			return falling_state
		if hanging_timer_started == false:
			hanging_timer_started = true
			hang_timer.start()
		
	return null
