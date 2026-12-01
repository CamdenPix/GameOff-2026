class_name Deactive extends ChildStateMachine
#@export var deactive_state: State
func _ready() -> void:
	print(current_state)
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
	remote_view_animal_name = self.name
	for child in get_children():
		child.parent = parent
		child.animal = self
	#print(animal)
	#print(current_state)
	#change_state(starting_state)
	current_state = deactive_state
	current_state_remote_view = current_state.to_string()
