#@tool
class_name Dirt extends StaticBody2D

func _ready() -> void:
	#body_entered.connect(_on_body_entered)
	#body_exited.connect(_on_body_exited)
	var parent = get_parent()
	if parent is TileMapReloader:
		parent.turn_my_dirt_off.connect(turn_collison_off)
		parent.turn_my_dirt_on.connect(turn_collison_on)
		
	set_collision_mask_value(1, true)
	set_collision_layer_value(1, true)
	set_collision_layer_value(7, true)
	#set_collision_mask_value(2, true)

func use_enter_trigger(body:Node2D) -> void:
	
	pass
func use_exit_trigger(body:Node2D) -> void:

	pass

func turn_collison_on():
	set_collision_layer_value(1, true)
func turn_collison_off():
	set_collision_layer_value(1, false)
