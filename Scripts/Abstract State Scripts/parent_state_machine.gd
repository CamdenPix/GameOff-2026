class_name ParentStateMachine extends Node
@export 
var debug_state_machine_label : Label

@export
var no_debug_labels: bool = false

@export
var starting_state_machine: ChildStateMachine

var current_state_machine: ChildStateMachine

@export var animal_changer: AnimalChanger
signal animal_request(current_animal, new_animal)

@export var deactive_state: ChildStateMachine
@export var base_state: ChildStateMachine
@export var sugar_glider: SugarGlider
@export var unlocks: Unlocks

func init(parent: Player) -> void:
	for child_state in get_children():
		child_state.init(parent)
	change_state_machine(starting_state_machine)
	animal_changer.request_new_animal(current_state_machine, starting_state_machine)
func change_state_machine(new_state_machine: ChildStateMachine) -> void:
	if current_state_machine:
		if new_state_machine is SugarGlider and unlocks.sugar_glider == false:
			return
		if new_state_machine is Mole and unlocks.mole == false:
			return
		animal_request.emit(current_state_machine, new_state_machine)
		if animal_changer.request_new_animal(current_state_machine, new_state_machine) == false:
			print('Failed to swtich states')
			return
		
	if current_state_machine:
		current_state_machine.exit(new_state_machine)
	var old_state_machine = current_state_machine
	current_state_machine = new_state_machine
	if old_state_machine:
		if old_state_machine.current_state is JumpingState:
			current_state_machine.change_state(current_state_machine.falling_state)
			#current_state_machine.current_state = current_state_machine.falling_state
		if old_state_machine.current_state is FallingState:
			
			current_state_machine.change_state(current_state_machine.falling_state)
			#current_state_machine.current_state = current_state_machine.falling_state
		if old_state_machine.current_state is WalkingState:
			current_state_machine.change_state(current_state_machine.falling_state)
			#current_state_machine.current_state = current_state_machine.walking_state
	if no_debug_labels == false:
		debug_state_machine_label.text = new_state_machine.to_string()
	current_state_machine.enter(old_state_machine)


func process_physics(delta: float) -> void:
	
	var new_state_machine = current_state_machine.process_physics(delta)
	if new_state_machine:
		change_state_machine(new_state_machine)

func process_input(event: InputEvent) -> void:
	
	var new_state_machine = current_state_machine.process_input(event)

	if new_state_machine:
		change_state_machine(new_state_machine)

func process_frame(delta: float) -> void:
	var new_state_machine = current_state_machine.process_frame(delta)
	if new_state_machine:
		change_state_machine(new_state_machine)
