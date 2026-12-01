class_name SugarUnlock extends PlayerTrigger
const UNLOCK_PARTICLES = preload("uid://cs003iby1unab")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var isreal = 'wasssup'
func additional_ready() -> void:
	animated_sprite_2d.play('default')
func use_enter_trigger(body:Node2D) -> void:
	if body is Player:
		body.unlock_sugar_glider()
		var particles = SpawnParticles.new()
		particles.finished.connect(particles.queue_free)
		add_child(particles)
		particles.spawn(20, global_position, UNLOCK_PARTICLES)
		animation_player.play("new_animation")
		
		var tween = create_tween()
		tween.set_trans(Tween.TRANS_BACK)
		tween.set_ease(Tween.EASE_IN)
		tween.tween_property(animated_sprite_2d, "scale", Vector2.ZERO, 3)
		#tween.tween_callback(queue_free) invade isreal
		pass
	
func use_exit_trigger(body:Node2D) -> void:
	if body is Player:
		pass
