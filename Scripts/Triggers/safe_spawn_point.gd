class_name SafeSpawnPoint extends PlayerTrigger
@export var target: Target
var default_font : Font
func use_enter_trigger(body:Node2D) -> void:
	if body is Player:
		body.new_safe_spawn_location(target.global_position)
		pass
	
func use_exit_trigger(body:Node2D) -> void:
	if body is Player:
		pass





func _process(delta):
	if Engine.is_editor_hint():
		queue_redraw()

func _draw() -> void:
	if Engine.is_editor_hint():
		default_font = ThemeDB.fallback_font
		draw_string(default_font, Vector2(-40, 20), "Target \nPosition", HORIZONTAL_ALIGNMENT_CENTER, 100, 10)
		if target:
			draw_line( to_local(global_position), to_local(target.global_position), Color.LIGHT_CORAL, 3.8)
	pass
	
