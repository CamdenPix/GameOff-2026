class_name Dirt extends StaticBody2D

func _ready() -> void:
	#body_entered.connect(_on_body_entered)
	#body_exited.connect(_on_body_exited)
	set_collision_mask_value(1, true)
	set_collision_layer_value(1, true)
	#set_collision_mask_value(2, true)

func use_enter_trigger(body:Node2D) -> void:
	
	pass
func use_exit_trigger(body:Node2D) -> void:

	pass
