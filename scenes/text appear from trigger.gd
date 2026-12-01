class_name TextApperFromTrigger extends Label

func  _ready() -> void:
	size.x = 0
	size.y = 0
	



func _on_dash_unlock_trigger() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale", Vector2(1,1), 3)
