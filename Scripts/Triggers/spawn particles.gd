class_name SpawnParticles extends GPUParticles2D
func _ready() -> void:
	emitting = false
	one_shot = true
	top_level = true
	lifetime = .5
	explosiveness = .8
func spawn(particle_amount:int, position: Vector2, material: ParticleProcessMaterial):
	process_material = material
	global_position = position
	amount = particle_amount
	emitting = true
	
