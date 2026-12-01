class_name FakeAnimal extends ChildStateMachine
func enter(oldStateMachine: State) ->void:
	#current_state = deactive_state
	pass
func exit(newStateMachine: State) ->void:
	pass

func animal_process_physics(delta:float) -> ChildStateMachine:
	return
func animal_process_input(event: InputEvent) -> ChildStateMachine:
	return
func animal_process_frame(delta: float ) -> ChildStateMachine:
	return
func init(parent: Player) -> void:
	pass
