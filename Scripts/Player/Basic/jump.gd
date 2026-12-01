@abstract
@icon("res://assets/chip-svgrepo-com.svg")
class_name JumpingState extends State

@export var falling_state: FallingState
@export var dashing_state: DashingState
@export var movement_and_data: MovementAndData
@export var hang_timer: Timer
var hanging_timer_started: bool = false
var is_hanging: bool = true
var released: bool = false
func enter(oldState: State) -> void:
	released = false
	hanging_timer_started = false
	is_hanging = true
	#parent.animations.play(animation_name)
	additional_enter_logic(oldState)
	parent.velocity.y = -animal.Jump_Velocity
	pass

func exit(newState: State) -> void:
	hanging_timer_started = false
	is_hanging = true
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
		if is_hanging == false:
			return falling_state
		if hanging_timer_started == false:
			hanging_timer_started = true
			hang_timer.start()
		if released:
			return falling_state
	#if parent.velocity.y + animal.Jump_Gravity * delta < 0 && Input.is_action_pressed("jump"):
		#parent.velocity.y += animal.Jump_Gravity * delta
		##print(Jump_Gravity, parent.velocity)
	#else:
		#parent.velocity.y *= .4
		
	
	return possible_state
func hang_timer_timeout() -> void:
	is_hanging = false
@abstract func additional_exit_logic(newState: State) -> void
@abstract func additional_enter_logic(oldState: State) -> void
@abstract func additional_process_physics_logic(delta:float) -> State
@abstract func additional_process_frame_logic(delta:float) -> State
@abstract func additional_process_input_logic(event: InputEvent) -> State
