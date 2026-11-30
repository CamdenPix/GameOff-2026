@abstract
@icon("res://assets/chip-svgrepo-com.svg")
class_name DashingState extends State
@export var dashing_time: Timer
@export var walkingState: WalkingState
@export var falling_state: FallingState
@export var jumping_state: JumpingState
@export var dash_speed: float = 350.0
@export var movement_and_data: MovementAndData
@export var animation: AnimationRequester
var direction: String
var timerTimedout: bool

func enter(oldState: State) -> void:
	additional_enter_logic(oldState)
	Globals.dash = 1
	var raw_input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).limit_length(1.0)
	if raw_input.length() == 0:
		parent.velocity.x = dash_speed
		parent.velocity.y = 0
	else:
		# Get angle from input
		var theta = atan(raw_input.y/raw_input.x)
		# Conform it to a circle. Dashing Diagonally shouldn't cover more distance?
		var x_direction = 1 if raw_input.x >= 0 else -1
		var y_direction = 1 if raw_input.y >= 0 else -1
		parent.velocity.x = abs(cos(theta) * dash_speed) * x_direction
		parent.velocity.y = abs(sin(theta) * dash_speed) * y_direction
		
	dashing_time.start()
	dashing_time.one_shot = true
	timerTimedout = false
	
	
	var theta = atan(raw_input.y/raw_input.x)
		# Conform it to a circle. Dashing Diagonally shouldn't cover more distance?
	var x_direction = 1 if raw_input.x >= 0 else -1
	var y_direction = 1 if raw_input.y >= 0 else -1
	if custom_animation_logic == true:
		if is_nan(abs(cos(theta)) * x_direction) == false:
			if raw_input.y == 1:
				animation.request_animation('Dash-down', self, animal)
				return
			if raw_input.y == -1:
				animation.request_animation('Dash-up', self, animal)
				return
				
				
			if abs(cos(theta)) * x_direction != 0 and abs(sin(theta)) * y_direction != 0:
				# ok we know that uh fucking this shit is making a digonal input
				if abs(sin(theta)) * y_direction > 0:
					animation.request_animation('Dash-right-down', self, animal)
					return
				else: 
					animation.request_animation('Dash-right-up', self, animal)
					return
				pass
		animation.request_animation('Dash-right', self, animal)
	return
	
	pass

func exit(newState: State) -> void:
	additional_exit_logic(newState)
	parent.velocity.y *= .4
	pass

func process_input(event: InputEvent) -> State:
	var possible_state : State = additional_process_input_logic(event)
	if possible_state:
		return possible_state
	if Input.is_action_just_pressed("jump"):
		return jumping_state
	return null

func process_frame(delta: float) -> State:
	var possible_state : State = additional_process_frame_logic(delta)
	if possible_state:
		return possible_state
	if(timerTimedout):
		if parent.is_on_floor():
			return walkingState
		else:
			return falling_state
	return null

func _on_timer_timeout() -> void:
	timerTimedout = true
	pass

func process_physics(delta: float) -> State:
	var possible_state : State = additional_process_physics_logic(delta)
	if possible_state:
		return possible_state
	return null

@abstract func additional_exit_logic(newState: State) -> void
@abstract func additional_enter_logic(oldState: State) -> void
@abstract func additional_process_physics_logic(delta:float) -> State
@abstract func additional_process_frame_logic(delta:float) -> State
@abstract func additional_process_input_logic(event: InputEvent) -> State
