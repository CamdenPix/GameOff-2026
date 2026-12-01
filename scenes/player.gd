class_name Player extends CharacterBody2D
@onready var velocity_label: Label = $VelocityLabel
@onready var parent_state_machine: ParentStateMachine = $ParentStateMachine
@onready var camera_state_machine: CameraStateMachine = $Director/StateMachine
@onready var target_position_state: TargetPositionState = $Director/StateMachine/TargetPosition
@onready var sprite: AnimatedSprite2D = $Animation/AnimatedSprite2D
@onready var mole: Mole = $ParentStateMachine/Mole
@onready var mole_dashing_state: MoleDashingState = $ParentStateMachine/Mole/Dashing
@onready var animation: AnimationRequester = $Animation
@onready var animation_player: AnimationPlayer = $Animation/AnimationPlayer
@onready var deactive_state_machine: Deactive = $ParentStateMachine/DeactiveStateMachine
@onready var dead: State = $ParentStateMachine/DeactiveStateMachine/Dead
@onready var gpu_particles_2d: GPUParticles2D = $Animation/GPUParticles2D
const DEATH_PARTICLES = preload("uid://bwywrqpu0uk0v")
@onready var camera_man: CameraMan = $Director/CameraMan
@onready var unlocks: Unlocks = $Unlocks


signal player_respawn
signal turn_dirt_collison_off
signal turn_dirt_collison_on
var safe_spawn_location: Vector2
func _ready() -> void:
	animation_player.play("RESET")
	parent_state_machine.init(self)
	safe_spawn_location = global_position
	
func _physics_process(delta: float) -> void:
	var text_velocity: String = "X: " + str(velocity.x) + "\n Y:" + str(velocity.y)
	velocity_label.text =  text_velocity
	parent_state_machine.process_physics(delta)
	#if velocity.x < 0:
		#sprite.flip_h = true
	#else:
		#sprite.flip_h = false
	move_and_slide()
func new_safe_spawn_location(location: Vector2):
	safe_spawn_location = location
func die():
	velocity.x = 0
	velocity.y = 0
	#
	parent_state_machine.change_state_machine(deactive_state_machine)
	deactive_state_machine.change_state(dead)
	var particles = SpawnParticles.new()
	particles.finished.connect(particles.queue_free)
	add_child(particles)
	particles.spawn(20, global_position, DEATH_PARTICLES)
	#gpu_particles_2d.emitting = true
	animation.request_animation("Death", parent_state_machine.current_state_machine.current_state, parent_state_machine.current_state_machine)
	animation_player.play("death")
func respawn():
	
	#await get_tree().create_timer(.5).timeout
	animation_player.play("RESET")
	global_position = safe_spawn_location
	camera_man.set_collision_mask_value(6, false)
	camera_man.global_position = global_position
	camera_man.set_collision_mask_value(6, true)
	
	parent_state_machine.change_state_machine(parent_state_machine.base_state)
	parent_state_machine.base_state.change_state(parent_state_machine.base_state.base_state)
func _input(event: InputEvent) -> void:
	parent_state_machine.process_input(event)

func _process(delta: float) -> void:
	parent_state_machine.process_frame(delta)
func check_dirt() -> bool:
	if parent_state_machine.current_state_machine == mole and mole.current_state == mole_dashing_state:
		return true
	return false

func unlock_sugar_glider():
	unlocks.sugar_glider = true
	
func unlock_mole():
	unlocks.mole = true

func unlock_dash():
	unlocks.dashing = true
	
func target_camera_position(target_position:Vector2):
	target_position_state.target_position = target_position
	camera_state_machine.change_state(target_position_state)

func return_camera_state_machine_to_default():
	camera_state_machine.change_state(camera_state_machine.base_state)


func _on_dead_respawn() -> void:
	player_respawn.emit()
	respawn()
	pass # Replace with function body.


func _on_dashing_mole_dashing() -> void:
	turn_dirt_collison_off.emit()
	pass # Replace with function body.


func _on_dashing_mole_done_dashing() -> void:
	turn_dirt_collison_on.emit()
	pass # Replace with function body.
