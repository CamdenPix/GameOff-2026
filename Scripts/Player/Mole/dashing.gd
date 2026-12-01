class_name MoleDashingState extends DashingState
const DIRT_PARTICLES = preload("uid://db4u8nhn4gjfd")
signal mole_dashing
signal mole_done_dashing
@export var dirt_area_2d: MoleDirt
func additional_exit_logic(newState: State) -> void:
	mole_done_dashing.emit()
	return
func additional_enter_logic(oldState: State) -> void:
	mole_dashing.emit()
	
	var raw_input = Vector2(
		Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
		Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).limit_length(1.0)
	
	var theta = atan(raw_input.y/raw_input.x)
		# Conform it to a circle. Dashing Diagonally shouldn't cover more distance?
	var x_direction = 1 if raw_input.x >= 0 else -1
	var y_direction = 1 if raw_input.y >= 0 else -1
	#parent.velocity.x = abs(cos(theta) * dash_speed) * x_direction
	#parent.velocity.y = abs(sin(theta) * dash_speed) * y_direction
	
func additional_process_physics_logic(delta:float) -> State:
	
	for dirt in dirt_area_2d.dirt_list:
		var particles = SpawnParticles.new()
		particles.finished.connect(particles.queue_free)
		add_child(particles)
		particles.spawn(20, dirt.global_position, DIRT_PARTICLES)
		dirt.queue_free()
	return
func additional_process_frame_logic(delta:float) -> State:
	return
func additional_process_input_logic(event: InputEvent) -> State:
	return
