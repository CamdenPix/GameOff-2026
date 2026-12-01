@icon("res://assets/animal-footprint-svgrepo-com.svg")

class_name SugarGlider extends ChildStateMachine
@export var penguin: Penguin
@export var mole: Mole
@export var animation: AnimationRequester
@export var gliding_state: FallingState
func enter(oldStateMachine: State) ->void:
	print(current_state)
	animation.request_animation(current_state.animation_name, current_state, self)
	if oldStateMachine.current_state is JumpingState:
		if Input.is_action_pressed("jump"):
			parent.velocity.y = 0
			change_state(gliding_state)
	if oldStateMachine.current_state is FallingState:
		if Input.is_action_pressed("jump"):
			
			change_state(gliding_state)
	pass
func exit(newStateMachine: State) ->void:
	pass

func animal_process_physics(delta:float) -> ChildStateMachine:
	if Input.is_action_just_pressed("swap_right_animal") or Input.is_action_just_pressed("swap_left_animal"):
		return penguin
	if Input.is_action_just_pressed("swap_down_animal"):
		return mole
	return
func animal_process_input(event: InputEvent) -> ChildStateMachine:
	
	
	return
func animal_process_frame(delta: float ) -> ChildStateMachine:
	return
